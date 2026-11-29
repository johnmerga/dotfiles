-- VS Code "Remote - SSH" for Neovim.
--
-- :RemoteStart lists the hosts from ~/.ssh/config. On first connect it
-- installs Neovim on the server (under ~/.remote-nvim), copies this config
-- over, starts Neovim there and attaches a local window to it through an SSH
-- tunnel. Language servers, search and the debugger run on the server.
--
-- Local needs: ssh and curl. Server needs: bash, and curl or wget.
return {
  "amitds1997/remote-nvim.nvim",
  version = "*", -- latest tagged release
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-telescope/telescope.nvim",
  },
  cmd = {
    "RemoteStart",
    "RemoteStop",
    "RemoteInfo",
    "RemoteCleanup",
    "RemoteConfigDel",
    "RemoteLog",
  },
  keys = {
    { "<leader>Rs", "<cmd>RemoteStart<cr>", desc = "Remote: connect to a server" },
    { "<leader>Rx", "<cmd>RemoteStop<cr>", desc = "Remote: stop a session" },
    { "<leader>Ri", "<cmd>RemoteInfo<cr>", desc = "Remote: session info" },
    { "<leader>Rl", "<cmd>RemoteLog<cr>", desc = "Remote: open log" },
  },
  opts = {
    remote = {
      copy_dirs = {
        config = {
          -- Upload the config as a tar stream over ssh instead of `scp -r`.
          -- The plugin copies "<config>/.", which scp rejects on OpenSSH
          -- older than 9.0 ("scp: error: unexpected filename: .").
          compression = { enabled = true },
        },
      },
    },
  },
}

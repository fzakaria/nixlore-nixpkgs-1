From: "c3n21" <c3n21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.sonarlint-nvim: init at 0-unstable-2025-04-18
Date: Sun, 02 Feb 2025 10:05:27 +0000
Message-ID: <377720.c2629327359@nixpkgs.nixlore.dev>
In-Reply-To: <377720@nixpkgs.nixlore.dev>
References: <377720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377720#issuecomment-2629327359
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/user-attachments/assets/7c224e70-feac-4913-9a7c-54918990a23d)
Even passing nodejs explicitly as `runtimeDeps` it still gives me this error (to see that you should add this handler in your NeoVim config)

```lua
vim.lsp.handlers['sonarlint/canShowMissingRequirementsNotification'] = function()
    return true
end
```

I will try to run NeoVim in a Ubuntu VM to see if it's something strictly related to how Nix builds NeoVim

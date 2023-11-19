From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] papirus-icon-theme: 20230901 -> 20231101
Date: Sun, 19 Nov 2023 22:41:29 +0000
Message-ID: <264845.r1738742716@nixpkgs.nixlore.dev>
In-Reply-To: <264845@nixpkgs.nixlore.dev>
References: <264845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264845#pullrequestreview-1738742716
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 264845` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- deepin.deepin-icon-theme

  5 packages built:

- catppuccin-papirus-folders
- epapirus-icon-theme
- papirus-icon-theme
- papirus-maia-icon-theme
- papirus-nord

`deepin.deepin-icon-theme` currently builds successfully on the master branch. However, attempting to build it with the changes in this PR results in the following error:
```
gtk-update-icon-cache: Failed to open file /nix/store/xm0c8fg4x9lcr6pbhg7zyx295br2dxv0-deepin-icon-theme-2023.04.03/share/icons/hicolor/.icon-theme.cache : Permission denied
/nix/store/ppy5gm6r676chda5ig5xgbhr8sb3rfap-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```

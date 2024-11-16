From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Sat, 16 Nov 2024 07:21:06 +0000
Message-ID: <317333.rc1844927751@nixpkgs.nixlore.dev>
In-Reply-To: <317333.rc1841829709@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev> <317333.rc1841829709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#discussion_r1844927751
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
> @@ -36,7 +36,6 @@
>    less = "lessc";
>    localtunnel = "lt";
>    lua-fmt = "luafmt";
> -  neovim = "neovim-node-host";

Gotcha, there was indeed still a neovim entry in there. Thanks for catching that. Removed.

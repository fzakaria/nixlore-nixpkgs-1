From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: move out to separate directory
Date: Tue, 10 Dec 2024 18:35:06 +0000
Message-ID: <364001.rc1878630167@nixpkgs.nixlore.dev>
In-Reply-To: <364001.patch.2440ed401952@nixpkgs.nixlore.dev>
References: <364001@nixpkgs.nixlore.dev> <364001.patch.2440ed401952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364001#discussion_r1878630167
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  vimUtils,
> +}:
> +let
> +  version = "0.0.12";
> +  src = fetchFromGitHub {
> +    owner = "yetone";
> +    repo = "avante.nvim";
> +    tag = "v" + version;

```suggestion
    tag = "v${version}";
```

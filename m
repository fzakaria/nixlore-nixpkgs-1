From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.helpview-nvim: init at 2024-08-12
Date: Fri, 23 Aug 2024 08:47:01 +0000
Message-ID: <334208.rc1728615009@nixpkgs.nixlore.dev>
In-Reply-To: <334208.rc1720918583@nixpkgs.nixlore.dev>
References: <334208@nixpkgs.nixlore.dev> <334208.rc1720918583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334208#discussion_r1728615009
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -4678,6 +4678,19 @@ final: prev:
> [...]
> +    pname = "helpview.nvim";
> +    version = "2024-08-12";
> +    src = fetchFromGitHub {
> +      owner = "OXY2DEV";
> +      repo = "helpview.nvim";
> +      rev = "49398d628d74283c5a389a6ced40bd8d2daaf56c";
> +      sha256 = "0b1z3gz1jpqzf71kjpkw9q3fxbjcdykxi65an6npci0acia49ga2";
> +      fetchSubmodules = true;

Update script automatically fetches all submodules, if any found. This line will just return on the next update.

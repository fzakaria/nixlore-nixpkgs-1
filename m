From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-nerdfont-nvim: init at 2025-02-06
Date: Wed, 12 Mar 2025 21:59:47 +0000
Message-ID: <389301.rc1992356566@nixpkgs.nixlore.dev>
In-Reply-To: <389301.patch.73619328fdcd@nixpkgs.nixlore.dev>
References: <389301@nixpkgs.nixlore.dev> <389301.patch.73619328fdcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389301#discussion_r1992356566
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1514,6 +1514,19 @@ final: prev:
> [...]
> +  blink-nerdfont-nvim = buildVimPlugin {
> +    pname = "blink-nerdfont.nvim";
> +    version = "2025-02-06";
> +    src = fetchFromGitHub {
> +      owner = "MahanRahmati";
> +      repo = "blink-nerdfont.nvim";
> +      rev = "2f3cedda78dcf4ef547128ce7f72f7b80e25501d";
> +      sha256 = "17cab659iiv6l67xjwk5kj624nhxmmng7xjbgimr4v86yhmirk4m";

```suggestion
      hash = "17cab659iiv6l67xjwk5kj624nhxmmng7xjbgimr4v86yhmirk4m";
```

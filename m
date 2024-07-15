From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_fishPlugins.hydro:_2022-02-21_=E2=86=92_2024-03?= =?utf-8?q?-24?=
Date: Mon, 15 Jul 2024 17:43:44 +0000
Message-ID: <327422.rc1678188361@nixpkgs.nixlore.dev>
In-Reply-To: <327422.patch.348a4d16b0d4@nixpkgs.nixlore.dev>
References: <327422@nixpkgs.nixlore.dev> <327422.patch.348a4d16b0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327422#discussion_r1678188361
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/hydro.nix b/pkgs/shells/fish/plugins/hydro.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "jorgebucaran";
>      repo = "hydro";
> -    rev = "d4875065ceea226f58ead97dd9b2417937344d6e";
> -    sha256 = "sha256-nXeDnqqOuZyrqGTPEQtYlFvrFvy1bZVMF4CA37b0lsE=";
> +    rev = "bc31a5ebc687afbfb13f599c9d1cc105040437e1";
> +    sha256 = "sha256-0MMiM0NRbjZPJLAMDXb+Frgm+du80XpAviPqkwoHjDA=";

Since this is using the SRI hash, please change it to `hash = "sha256-whatever";`

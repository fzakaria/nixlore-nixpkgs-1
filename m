From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.78.1 -> 0.78.2
Date: Sun, 11 May 2025 22:38:34 +0000
Message-ID: <405946.rc2083639183@nixpkgs.nixlore.dev>
In-Reply-To: <405946.patch.68004e59c8ed@nixpkgs.nixlore.dev>
References: <405946@nixpkgs.nixlore.dev> <405946.patch.68004e59c8ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405946#discussion_r2083639183
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
> @@ -6,15 +6,15 @@
> [...]
> +  version = "0.78.2";
>  
>    src = fetchFromGitHub {
>      owner = "gruntwork-io";
> -    repo = pname;
> -    tag = "v${version}";
> -    hash = "sha256-tGQGBZAg9nu3s2ulhz65/dmYWWBdaCod0baMoRXOCVU=";
> +    repo = finalAttrs.pname;

Lets update the `repo` field to `terragrunt`

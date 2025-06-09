From: "Neurofibromin" <Neurofibromin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaomp: init at 0.4.2
Date: Mon, 09 Jun 2025 09:45:11 +0000
Message-ID: <414760.rc2135411182@nixpkgs.nixlore.dev>
In-Reply-To: <414760.rc2135396360@nixpkgs.nixlore.dev>
References: <414760@nixpkgs.nixlore.dev> <414760.rc2135396360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414760#discussion_r2135411182
X-GitHub-Login: Neurofibromin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaomp/package.nix b/pkgs/by-name/mf/mfaomp/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "mfaomp";
> +  version = "0.4.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Neurofibromin";
> +    repo = finalAttrs.pname;
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-b8eIG5UC1i4yfHSStNwhgIttTS+g511RmFJ5OYxeYvM=";

Done

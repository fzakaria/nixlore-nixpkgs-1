From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cy: init at 1.0.0
Date: Mon, 14 Oct 2024 23:33:37 +0000
Message-ID: <348639.rc1800232452@nixpkgs.nixlore.dev>
In-Reply-To: <348639.patch.b7a9da6a9131@nixpkgs.nixlore.dev>
References: <348639@nixpkgs.nixlore.dev> <348639.patch.b7a9da6a9131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348639#discussion_r1800232452
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cy/package.nix b/pkgs/by-name/cy/cy/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cy";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "cfoust";
> +    repo = "cy";
> +    rev = "v1.0.0";

prefer refs/tags/v1.0.0, or even refs/tags/v{finalAttrs.version}

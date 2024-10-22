From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objfw: init at 1.1.7
Date: Tue, 22 Oct 2024 11:18:22 +0000
Message-ID: <348756.rc1810530496@nixpkgs.nixlore.dev>
In-Reply-To: <348756.rc1810336920@nixpkgs.nixlore.dev>
References: <348756@nixpkgs.nixlore.dev> <348756.rc1810336920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348756#discussion_r1810530496
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "objfw";
> +  version = "1.1.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "ObjFW";
> +    repo = "ObjFW";
> +    rev = "1.1.7-release";

Thanks, done!

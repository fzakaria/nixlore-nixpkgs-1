From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softflowd: init at 1.1.1
Date: Sat, 22 Feb 2025 17:45:48 +0000
Message-ID: <379809.rc1966567203@nixpkgs.nixlore.dev>
In-Reply-To: <379809.rc1966352818@nixpkgs.nixlore.dev>
References: <379809@nixpkgs.nixlore.dev> <379809.rc1966352818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379809#discussion_r1966567203
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softflowd/package.nix b/pkgs/by-name/so/softflowd/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "softflowd";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "irino";
> +    repo = "softflowd";
> +    tag = "softflowd-v${finalAttrs.version}";
> +    hash = "sha256-yeLVRkdNNvq072b7lMX3sE72uAxEvErM1VnuPqvwEdU=";

Looks like author has updated the tag (to fix a missing version bump in version output)

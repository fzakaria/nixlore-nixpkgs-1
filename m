From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt: init at v0.4.2
Date: Tue, 30 Apr 2024 15:26:31 +0000
Message-ID: <308015.rc1585032457@nixpkgs.nixlore.dev>
In-Reply-To: <308015.patch.5a92bab5eb8a@nixpkgs.nixlore.dev>
References: <308015@nixpkgs.nixlore.dev> <308015.patch.5a92bab5eb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308015#discussion_r1585032457
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt/package.nix b/pkgs/by-name/tt/tt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "tt";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "lemnos";
> +    repo = "tt";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "oe0gegMINVmbw1UPvSy9G67D4amQTumlrgvb8H+Y4IM=";

Any specific reason why `sha256` is used rather than the preferred to `hash` with a `sha256-…` prefixed value (as is done with `vendorHash`)?

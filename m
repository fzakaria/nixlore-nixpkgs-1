From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flawz: init at 0.2.0
Date: Tue, 21 May 2024 08:31:15 +0000
Message-ID: <312751.rc1607880815@nixpkgs.nixlore.dev>
In-Reply-To: <312751.patch.8f31c8a21416@nixpkgs.nixlore.dev>
References: <312751@nixpkgs.nixlore.dev> <312751.patch.8f31c8a21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312751#discussion_r1607880815
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flawz/package.nix b/pkgs/by-name/fl/flawz/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "flawz";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "orhun";
> +    repo = "${pname}";

```suggestion
    repo = "flawz";
```

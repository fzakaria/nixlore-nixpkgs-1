From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxw: init at 0.1.2
Date: Wed, 12 Feb 2025 09:59:46 +0000
Message-ID: <381313.rc1952333890@nixpkgs.nixlore.dev>
In-Reply-To: <381313.patch.f34f403bf5c2@nixpkgs.nixlore.dev>
References: <381313@nixpkgs.nixlore.dev> <381313.patch.f34f403bf5c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381313#discussion_r1952333890
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mx/mxw/package.nix b/pkgs/by-name/mx/mxw/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "mxw";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "dkbednarczyk";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

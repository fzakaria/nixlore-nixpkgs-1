From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] axmldec: init at 1.2.0
Date: Thu, 26 Oct 2023 00:53:47 +0000
Message-ID: <263474.rc1372453230@nixpkgs.nixlore.dev>
In-Reply-To: <263474.patch.e3453eac4aa9@nixpkgs.nixlore.dev>
References: <263474@nixpkgs.nixlore.dev> <263474.patch.e3453eac4aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263474#discussion_r1372453230
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ax/axmldec/package.nix b/pkgs/by-name/ax/axmldec/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "axmldec";
> +  version = "v1.2.0";
> +
> +  src = fetchFromGitHub {
> +    repo = "axmldec";
> +    owner = "ytsutano";
> +    rev = version;

```suggestion
    rev = "v${version}";
```

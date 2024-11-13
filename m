From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] visual-hexdiff: init at 0.0.53
Date: Wed, 13 Nov 2024 15:05:55 +0000
Message-ID: <327172.rc1840526854@nixpkgs.nixlore.dev>
In-Reply-To: <327172.patch.aef0614650a9@nixpkgs.nixlore.dev>
References: <327172@nixpkgs.nixlore.dev> <327172.patch.aef0614650a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327172#discussion_r1840526854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visual-hexdiff/package.nix b/pkgs/by-name/vi/visual-hexdiff/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +stdenv.mkDerivation {
> +  pname = "visual-hexdiff";
> +  version = "0.0.53";
> +
> +  src = fetchurl {
> +    url = "mirror://ubuntu/pool/universe/h/hexdiff/hexdiff_0.0.53.orig.tar.gz";
> +    sha256 = "sha256-M1bmkW63pHlfl9zNWEq0EGN1rpVGo+BTUKM9ot4HWqo=";

```suggestion
    hash = "sha256-M1bmkW63pHlfl9zNWEq0EGN1rpVGo+BTUKM9ot4HWqo=";
```

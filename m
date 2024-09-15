From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgdboop: init at 1.2.8
Date: Sun, 15 Sep 2024 08:15:04 +0000
Message-ID: <341468.rc1759992186@nixpkgs.nixlore.dev>
In-Reply-To: <341468.patch.c81f0ea7da88@nixpkgs.nixlore.dev>
References: <341468@nixpkgs.nixlore.dev> <341468.patch.c81f0ea7da88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341468#discussion_r1759992186
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imtoolkit/package.nix b/pkgs/by-name/im/imtoolkit/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "imtoolkit";
> +  version = "3.15";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/imtoolkit/${version}/Docs%20and%20Sources/im-${version}_Sources.tar.gz";
> +    sha256 = "sha256-NsxCV/j1+BEouFS7O+KcXL3QkUdlKPMVr2ZtCTC5tX4=";

```suggestion
    hash = "sha256-NsxCV/j1+BEouFS7O+KcXL3QkUdlKPMVr2ZtCTC5tX4=";
```

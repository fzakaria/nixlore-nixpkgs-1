From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redbean: init at 2.2
Date: Sat, 06 Jan 2024 10:11:56 +0000
Message-ID: <278907.rc1443682642@nixpkgs.nixlore.dev>
In-Reply-To: <278907@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907#discussion_r1443682642
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/redbean/package.nix b/pkgs/by-name/ra/redbean/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "redbean";
> +  version = "2.2";
> +
> +  src = fetchurl {
> +    url = "https://redbean.dev/redbean-${version}.com";
> +    sha256 = "sha256-24/HzFp3A7fMuDCjZutp5yj8eJL9PswJPAidg3qluRs=";

```suggestion
    hash = "sha256-24/HzFp3A7fMuDCjZutp5yj8eJL9PswJPAidg3qluRs=";
```

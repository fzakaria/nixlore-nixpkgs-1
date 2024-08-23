From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wal-listener: init at 2.6.1
Date: Fri, 23 Aug 2024 18:27:24 +0000
Message-ID: <336815.rc1729367976@nixpkgs.nixlore.dev>
In-Reply-To: <336815.patch.faca03214205@nixpkgs.nixlore.dev>
References: <336815@nixpkgs.nixlore.dev> <336815.patch.faca03214205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336815#discussion_r1729367976
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wal-listener/package.nix b/pkgs/by-name/wa/wal-listener/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "wal-listener";
> +  version = "2.6.1";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "ihippik";
> +    repo = "wal-listener";
> +    sha256 = "sha256-OqjCFIdU4wCiPGIMrlp+nGVr0XTNHTE8zB8/toZtM44=";

```suggestion
    owner = "ihippik";
    repo = "wal-listener";
    rev = "v${version}";
    hash = "sha256-OqjCFIdU4wCiPGIMrlp+nGVr0XTNHTE8zB8/toZtM44=";
```

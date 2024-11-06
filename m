From: "max-niederman" <max-niederman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-v5: init at 0.8.2
Date: Wed, 06 Nov 2024 02:58:05 +0000
Message-ID: <353564.rc1830327887@nixpkgs.nixlore.dev>
In-Reply-To: <353564.rc1829536739@nixpkgs.nixlore.dev>
References: <353564@nixpkgs.nixlore.dev> <353564.rc1829536739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353564#discussion_r1830327887
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-v5/package.nix b/pkgs/by-name/ca/cargo-v5/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    dbus
> +    udev
> +    openssl
> +  ];
> +

```
error: unexpected argument '--version' found

Usage: cargo <COMMAND>

For more information, try '--help'.
```

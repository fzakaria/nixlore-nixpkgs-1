From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpig: init at 1.6
Date: Sun, 31 Mar 2024 21:54:35 +0000
Message-ID: <300555.rc1545816119@nixpkgs.nixlore.dev>
In-Reply-To: <300555.patch.7583ec12b017@nixpkgs.nixlore.dev>
References: <300555@nixpkgs.nixlore.dev> <300555.patch.7583ec12b017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300555#discussion_r1545816119
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dh/dhcpig/package.nix b/pkgs/by-name/dh/dhcpig/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.wheel
> +    python3.pkgs.scapy
> +  ];
> +
> +  buildInputs = [ ];

```suggestion
```
If we're not defining any `buildInputs`, I think we're safe to remove this.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dnspython: modernize
Date: Mon, 14 Apr 2025 12:34:39 +0000
Message-ID: <397242.rc2042049199@nixpkgs.nixlore.dev>
In-Reply-To: <397242.patch.ee09db7e0dd7@nixpkgs.nixlore.dev>
References: <397242@nixpkgs.nixlore.dev> <397242.patch.ee09db7e0dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397242#discussion_r2042049199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -2,59 +2,43 @@
> [...]
> +    dnssec = [ cryptography ];
>      trio = [ trio ];
> -    curio = [
> -      curio
> -      sniffio
> -    ];
> -    DOQ = [ aioquic ];
> +    doq = [ aioquic ];

we miss wmi here but that is also not packaged

```suggestion
    doq = [ aioquic ];
    # wmi = [ wmi ]; not packaged yet
```

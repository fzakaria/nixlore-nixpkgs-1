From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Mon, 01 Apr 2024 18:25:10 +0000
Message-ID: <299409.rc1546679977@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.c27b3d670716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1546679977
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,203 @@
> [...]
> +      ```
> +
> +      # Arguments
> +
> +      - [address] An IPv4 address.
> +      - [prefixLength] A prefix length.
> +    */
> +    _makeIPv4 = address: prefixLength: {

This seems a bit more descriptive, but also drop the suffix to be consistent with the other functions.

```suggestion
    _parse = address: prefixLength: {
```

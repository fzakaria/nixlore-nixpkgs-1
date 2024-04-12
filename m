From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Fri, 12 Apr 2024 06:19:16 +0000
Message-ID: <299409.rc1562066276@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1557987082@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1557987082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1562066276
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,220 @@
> [...]
> +      ```
> +
> +      # Arguments
> +
> +      - [address] An IPv4 address.
> +      - [prefixLength] A prefix length.
> +    */
> +    _parse = address: prefixLength: {

I'm having a hard time understanding your suggestion. What is the first argument for these parse functions supposed to do?

For example, in `_parseIp "lib.network.ipv4.someFunction" "12.34.56.78"`, I don't understand what the intent of passing `"lib.network.ipv4.someFunction"` and how it would be used in the function.

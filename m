From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Fri, 12 Apr 2024 00:04:48 +0000
Message-ID: <299409.rc1561869351@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1557931313@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1557931313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1561869351
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/internal.nix b/lib/network/internal.nix
> @@ -0,0 +1,220 @@
> [...]
> +      Given a base and exponent, calculates base raised to the exponent.
> +
> +      # Example
> +
> +      ```nix
> +      pow 2 3
> +      => 8
> +      ```

I know but I can't help writing consistent docs for everything :)

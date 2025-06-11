From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: add TLSRPT support
Date: Wed, 11 Jun 2025 12:27:05 +0000
Message-ID: <415460.rc2140002944@nixpkgs.nixlore.dev>
In-Reply-To: <415460.patch.9e46b1f5148c@nixpkgs.nixlore.dev>
References: <415460@nixpkgs.nixlore.dev> <415460.patch.9e46b1f5148c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415460#discussion_r2140002944
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtlsrpt/package.nix b/pkgs/by-name/li/libtlsrpt/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  separateDebugInfo = true;
> +
> +  meta = {
> +    description = "A low-level C Library to implement TLSRPT into a MTA";

```suggestion
    description = "Low-level C Library to implement TLSRPT into a MTA";
```

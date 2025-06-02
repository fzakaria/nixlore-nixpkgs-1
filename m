From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Mon, 02 Jun 2025 13:22:56 +0000
Message-ID: <413095.rc2121141535@nixpkgs.nixlore.dev>
In-Reply-To: <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev> <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#discussion_r2121141535
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd-else/package.nix b/pkgs/by-name/pd/pd-else/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    description = "ELSE - EL Locus Solus' Externals for Pure Data";
> +    longDescription = ''
> +      ELSE is a library of externals and abstractions for Pure Data.
> +      It provides a comprehensive set of tools for signal processing,
> +      MIDI, GUI, and more in Pure Data.
> +    '';
> +    homepage = "https://github.com/porres/pd-else";
> +    license = licenses.wtfpl;

```suggestion
    license = lib.licenses.wtfpl;
```

From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Mon, 02 Jun 2025 01:18:28 +0000
Message-ID: <413095.rc2119815572@nixpkgs.nixlore.dev>
In-Reply-To: <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev> <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#discussion_r2119815572
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd-else/package.nix b/pkgs/by-name/pd/pd-else/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      ELSE is a library of externals and abstractions for Pure Data.
> +      It provides a comprehensive set of tools for signal processing,
> +      MIDI, GUI, and more in Pure Data.
> +    '';
> +    homepage = "https://github.com/porres/pd-else";
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;
> +    maintainers = [];

Add at least one package maintainer in `meta.maintainers` so there is a responsible party for future updates and fixes.
```suggestion
    maintainers = [ lib.maintainers.unmaintained ];
```

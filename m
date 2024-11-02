From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kimai, nixos/kimai: init at 2.24.0
Date: Sat, 02 Nov 2024 22:30:36 +0000
Message-ID: <353187.rc1826864649@nixpkgs.nixlore.dev>
In-Reply-To: <353187.rc1826775296@nixpkgs.nixlore.dev>
References: <353187@nixpkgs.nixlore.dev> <353187.rc1826775296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353187#discussion_r1826864649
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    # composer.json.
> +    mkdir -p "$out"/share/php/kimai "$out"/bin
> +    ln -s "$out"/share/php/kimai/bin/console "$out"/bin/console
> +  '';
> +
> +  passthru.tests = {
> +    kimai = nixosTests.kimai;
> +  }

Well... the error was introduced when I was trying to add `passthru.tests` attribute last-minute. Should have tested the final version before submitting. Fixed.

From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dia-browser: init at 0.38.0-65530
Date: Sat, 19 Jul 2025 22:51:58 +0000
Message-ID: <420060.rc2217495116@nixpkgs.nixlore.dev>
In-Reply-To: <420060.patch.326d781235a2@nixpkgs.nixlore.dev>
References: <420060@nixpkgs.nixlore.dev> <420060.patch.326d781235a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420060#discussion_r2217495116
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dia-browser/package.nix b/pkgs/by-name/di/dia-browser/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    '';
> +  });
> +
> +  meta = {
> +    description = "Dia the AI browser from The Browser Company";
> +    homepage = "https://www.diabrowser.com/";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ donteatoreo ];

Even before reviewing the derivation itself and checking whether upstream is publishing security updates in a timely manner, there is no way this will be merged as-is because it is missing a committer among its maintainers, as per <https://github.com/NixOS/nixpkgs/tree/83600da16454bcb09883e19dfd059959b57b8dc0/pkgs#quick-start-to-adding-a-package>:

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

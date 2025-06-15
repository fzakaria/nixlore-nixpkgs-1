From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.systemd: init at 0.1.2-unstable-2018-06-11
Date: Sun, 15 Jun 2025 15:38:09 +0000
Message-ID: <416733.rc2148317979@nixpkgs.nixlore.dev>
In-Reply-To: <416733.patch.7c701efdc221@nixpkgs.nixlore.dev>
References: <416733@nixpkgs.nixlore.dev> <416733.patch.7c701efdc221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416733#discussion_r2148317979
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/systemd/default.nix b/pkgs/development/php-packages/systemd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "PHP extension allowing native interaction with systemd and its journal";
> +    homepage = "https://github.com/systemd/php-systemd";
> +    license = lib.licenses.mit;
> +    teams = [ lib.teams.php ];
> +  };

Is this extension working for all the available PHP versions in `nixpkgs` ?

From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kimai, nixos/kimai: init at 2.24.0
Date: Sat, 02 Nov 2024 20:32:46 +0000
Message-ID: <353187.rc1826785178@nixpkgs.nixlore.dev>
In-Reply-To: <353187.patch.29e586e508e6@nixpkgs.nixlore.dev>
References: <353187@nixpkgs.nixlore.dev> <353187.patch.29e586e508e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353187#discussion_r1826785178
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    homepage = "https://www.kimai.org/";
> +    license = lib.licenses.agpl3Plus;
> +    longDescription = "
> +      Kimai is a web-based multi-user time-tracking application. Works great for
> +      everyone: freelancers, companies, organizations - everyone can track their
> +      times, generate reports, create invoices and do so much more.
> +    ";
> +    maintainers = lib.teams.php.members;

I don't *think* maintenance of this should just be assigned to the PHP team based on this software being written in PHP, but perhaps I'm unaware of outside information or PHP specific conventions here.

Usually you would first init yourself as a maintainer in [`/maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/a5337b56fe644823e36acb7d59859c50056a377d/maintainers/maintainer-list.nix), then init this package with yourself as the maintainer.

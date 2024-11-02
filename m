From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kimai, nixos/kimai: init at 2.24.0
Date: Sat, 02 Nov 2024 22:31:29 +0000
Message-ID: <353187.rc1826864822@nixpkgs.nixlore.dev>
In-Reply-To: <353187.rc1826785178@nixpkgs.nixlore.dev>
References: <353187@nixpkgs.nixlore.dev> <353187.rc1826785178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353187#discussion_r1826864822
X-GitHub-Login: peat-psuwit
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

I was copy-pasting this area of snippet and didn't think about it much. Added my name to the maintainer list and set maintainers of the package and the test to myself.

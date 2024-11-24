From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] distant: init at 0.20.0
Date: Sun, 24 Nov 2024 03:35:13 +0000
Message-ID: <358612.rc1855342931@nixpkgs.nixlore.dev>
In-Reply-To: <358612.patch.e4203df5ada4@nixpkgs.nixlore.dev>
References: <358612@nixpkgs.nixlore.dev> <358612.patch.e4203df5ada4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358612#discussion_r1855342931
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/distant/default.nix b/pkgs/tools/networking/distant/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = {
> +    description = "Distant - A fast, secure remote development tool";
> +    homepage = "https://github.com/chipsenkbeil/distant";
> +    license = lib.licenses.mit;
> +    maintainers = [
> +      "chipsenkbeil"
> +      "westernwontons"
> +    ];

Maintainers are supposed to be handles defined in lib/maintainers.nix.

Check the header of that file and create a separate commit for each maintainer. The package commit should come after.

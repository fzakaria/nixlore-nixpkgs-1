From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammarelay-rs: init at 0.3.2
Date: Sun, 10 Dec 2023 23:44:47 +0000
Message-ID: <273383.rc1421841623@nixpkgs.nixlore.dev>
In-Reply-To: <273383.rc1421816514@nixpkgs.nixlore.dev>
References: <273383@nixpkgs.nixlore.dev> <273383.rc1421816514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273383#discussion_r1421841623
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-gammarelay-rs/package.nix b/pkgs/by-name/wl/wl-gammarelay-rs/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  nativeBuildInput = [stdenv.cc];
> +
> +  meta = {
> +    description = "A simple program that provides DBus interface to control display temperature and brightness under wayland without flickering.";
> +    homepage = "https://github.com/MaxVerevkin/wl-gammarelay-rs";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "wl-gammarelay-rs";
> +    maintainers = with lib.maintainers; [quantenzitrone];

The RFC you linked above (currently) says:

> - Brackets and braces are generally written with a space on the inside, like `[ `, ` ]`, `{ ` and ` }`.

So applying this suggestion would be consistent with applying the RFC's suggested formatting earlier.

But from personal experience, being overly pedantic about this not-yet-standardised formatting stuff is incredibly frustrating to deal with, so this isn't a blocking issue for me.

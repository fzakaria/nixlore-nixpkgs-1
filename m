From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Mon, 16 Sep 2024 01:41:28 +0000
Message-ID: <341856.rc1760443828@nixpkgs.nixlore.dev>
In-Reply-To: <341856.rc1760435386@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.rc1760435386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760443828
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    mv usr/* opt $out/
> +    substituteInPlace $out/bin/muse-sounds-manager --replace-fail /opt/ $out/opt/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Manage MuseScore Libraries";

Sorry, I just realized that adding the word Hub to the desccription would be a good idea as well.
As some might search for Muse Hub because they don't know the name for the linux version.
So maybe 

"Manage Muse Hub Sounds libraries for MuseScore"

Thanks for listening. :heart:

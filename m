From: "zacharyweiss" <zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluebubbles: init at 1.15.4
Date: Sun, 04 May 2025 21:30:32 +0000
Message-ID: <404147.rc2072719104@nixpkgs.nixlore.dev>
In-Reply-To: <404147.rc2072716904@nixpkgs.nixlore.dev>
References: <404147@nixpkgs.nixlore.dev> <404147.rc2072716904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404147#discussion_r2072719104
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluebubbles/package.nix b/pkgs/by-name/bl/bluebubbles/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Cross-platform iMessage client";
> +    homepage = "https://github.com/BlueBubblesApp/bluebubbles-app";
> +    mainProgram = "bluebubbles";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.linux;

Despite the "About" section's "even macOS" verbiage, in their releases, the only binary they distribute intended for macOS is the [server](https://github.com/BlueBubblesApp/bluebubbles-server), with the upstream repo being built for Windows / Linux / Android / web only. 

Should we attempt to build for macOS nonetheless?

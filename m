From: "YvesStraten" <YvesStraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skimpdf: init at 1.7.2
Date: Mon, 19 Feb 2024 03:21:48 +0000
Message-ID: <277052.rc1493963040@nixpkgs.nixlore.dev>
In-Reply-To: <277052.rc1485632123@nixpkgs.nixlore.dev>
References: <277052@nixpkgs.nixlore.dev> <277052.rc1485632123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277052#discussion_r1493963040
X-GitHub-Login: YvesStraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skimpdf/package.nix b/pkgs/by-name/sk/skimpdf/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    cp -R *.app $out/Applications
> +  '';
> +
> +  meta = with lib; {
> +    description = "Skim is a PDF reader and note-taker for OS X";
> +    homepage = "https://skim-app.sourceforge.io/";
> +    license = licenses.bsd0;
> +    mainProgram = "Skim.app";

Oh wait sorry, for some reason my changes to the installPhase did not get synced, fixing it right now

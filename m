From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Fri, 21 Jun 2024 18:35:24 +0000
Message-ID: <315409.rc1649311145@nixpkgs.nixlore.dev>
In-Reply-To: <315409.patch.65bab2dcdb75@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev> <315409.patch.65bab2dcdb75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#discussion_r1649311145
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://ossia.io/score/about.html";
> +    description = "A sequencer for audio-visual artists, designed to enable the creation of interactive shows, museum installations, intermedia digital artworks, interactive music and more";
> +    platforms = [ "x86_64-linux" ];

Not even `platforms.linux`? It supports raspberry pi though

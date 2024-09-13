From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klong: init at 20221212
Date: Fri, 13 Sep 2024 02:02:15 +0000
Message-ID: <341279.rc1758066359@nixpkgs.nixlore.dev>
In-Reply-To: <341279.rc1755928831@nixpkgs.nixlore.dev>
References: <341279@nixpkgs.nixlore.dev> <341279.rc1755928831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341279#discussion_r1758066359
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/klong/default.nix b/pkgs/development/interpreters/klong/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  fixupPhase = ''
> +    mkdir -p $out/lib
> +    cp lib/*.kg $out/lib
> +    wrapProgram $out/bin/kg --prefix KLONGPATH $out/lib
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple Array programming language.";

This is still not fixed

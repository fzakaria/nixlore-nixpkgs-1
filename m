From: "casaca24" <casaca24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klong: init at 20221212
Date: Thu, 12 Sep 2024 02:52:06 +0000
Message-ID: <341279.rc1756021000@nixpkgs.nixlore.dev>
In-Reply-To: <341279.rc1755928612@nixpkgs.nixlore.dev>
References: <341279@nixpkgs.nixlore.dev> <341279.rc1755928612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341279#discussion_r1756021000
X-GitHub-Login: casaca24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/klong/default.nix b/pkgs/development/interpreters/klong/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  fixupPhase = ''
> +    mkdir -p $out/lib
> +    cp lib/*.kg $out/lib
> +    wrapProgram $out/bin/kg --prefix KLONGPATH $out/lib
> +  '';
> +
> +  meta = with lib; {

got it, thank you.

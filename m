From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] everforest-cursors: init at 3212590527
Date: Tue, 08 Jul 2025 21:38:44 +0000
Message-ID: <413378.rc2193485936@nixpkgs.nixlore.dev>
In-Reply-To: <413378.rc2146430057@nixpkgs.nixlore.dev>
References: <413378@nixpkgs.nixlore.dev> <413378.rc2146430057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413378#discussion_r2193485936
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/everforest-cursors/package.nix b/pkgs/by-name/ev/everforest-cursors/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/icons
> +    cp -r ./everforest-cursors* $out/share/icons
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Done

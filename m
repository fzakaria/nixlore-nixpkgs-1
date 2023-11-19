From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add zapzap application
Date: Sun, 19 Nov 2023 17:24:36 +0000
Message-ID: <268513.rc1398462034@nixpkgs.nixlore.dev>
In-Reply-To: <268513.r1738688466@nixpkgs.nixlore.dev>
References: <268513@nixpkgs.nixlore.dev> <268513.r1738688466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268513#discussion_r1398462034
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zapzap/default.nix b/pkgs/applications/networking/instant-messengers/zapzap/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    python setup.py install --prefix=$out
> +    mkdir -p $out/usr/share/applications
> +    cp -R share/applications/com.rtosta.zapzap.desktop $out/usr/share/applications/com.rtosta.zapzap.desktop
> +    mkdir -p $out/usr/share/icons/hicolor/scalable/apps/
> +    cp -R share/icons/com.rtosta.zapzap.svg $out/usr/share/icons/hicolor/scalable/apps/com.rtosta.zapzap.svg
> +  '';
> +
> +  meta = with lib; {

Meta can have a `changelog` (based on the GitHub releases) and `mainProgram` sections

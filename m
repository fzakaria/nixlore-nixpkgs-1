From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-ffmpeg-prebuilt: init at 0.89.0
Date: Sat, 11 May 2024 20:45:30 +0000
Message-ID: <310810.rc1597505404@nixpkgs.nixlore.dev>
In-Reply-To: <310810@nixpkgs.nixlore.dev>
References: <310810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310810#discussion_r1597505404
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix b/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    '';
> +
> +  meta = with lib; {
> +    description = "An app runtime based on Chromium and node.js";
> +    homepage = "https://nwjs.io/";
> +    platforms = [ "i686-linux" "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    maintainers = [ maintainers.mikaelfangel ];

Next time, it would be nice if you asked me if I wanted to maintain a package before you just added me. 😃

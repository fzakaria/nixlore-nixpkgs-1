From: "ilya-epifanov" <ilya-epifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-ffmpeg-prebuilt: init at 0.89.0
Date: Sun, 12 May 2024 09:25:09 +0000
Message-ID: <310810.rc1597597153@nixpkgs.nixlore.dev>
In-Reply-To: <310810.rc1597505404@nixpkgs.nixlore.dev>
References: <310810@nixpkgs.nixlore.dev> <310810.rc1597505404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310810#discussion_r1597597153
X-GitHub-Login: ilya-epifanov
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

I didn't mean to :) I just used the nwjs package as a template. But now that I think of it, I'm not sure if I can be a reliable maintainer. Can I leave you as a maintainer?

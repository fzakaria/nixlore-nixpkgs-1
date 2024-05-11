From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-ffmpeg-prebuilt: init at 0.89.0
Date: Sat, 11 May 2024 20:41:41 +0000
Message-ID: <310810.rc1597504940@nixpkgs.nixlore.dev>
In-Reply-To: <310810@nixpkgs.nixlore.dev>
References: <310810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310810#discussion_r1597504940
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix b/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  meta = with lib; {
> +    description = "An app runtime based on Chromium and node.js";
> +    homepage = "https://nwjs.io/";
> +    platforms = [ "i686-linux" "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    maintainers = [ maintainers.mikaelfangel ];
> +    mainProgram = "nw";
> +    license = licenses.bsd3;

The license used is not bsd3, but gpl2Plus.
```suggestion
    license = licenses.gpl2Plus;
```

See: https://github.com/nwjs-ffmpeg-prebuilt/nwjs-ffmpeg-prebuilt/blob/baeff9167e776112b2401e2ea5bce9e9622c099d/LICENSE#L296

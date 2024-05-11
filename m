From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-ffmpeg-prebuilt: init at 0.89.0
Date: Sat, 11 May 2024 20:59:35 +0000
Message-ID: <310810.rc1597506940@nixpkgs.nixlore.dev>
In-Reply-To: <310810.rc1597426141@nixpkgs.nixlore.dev>
References: <310810@nixpkgs.nixlore.dev> <310810.rc1597426141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310810#discussion_r1597506940
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix b/pkgs/development/tools/nwjs-ffmpeg-prebuilt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "nwjs-ffmpeg-prebuilt";
> +  inherit version;
> +
> +  src =
> +    let
> +      hashes = {
> +        "x64" = "0ala43qhg0zi662d3yahbcxrnpx9439jlqwdsi58ck5p36ih9mp0";
> +        "ia32" = "0ala43qhg0zi662d3yahbcxrnpx9439jlqwdsi58ck5p36ih9mp0";

For some reason, it appears like it's the same zip for both ia32 and x86?

![20240511_22h56m20s_grim](https://github.com/NixOS/nixpkgs/assets/34864484/8584a3ba-5753-4fac-ac5b-d023c8e46e32)

From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nwjs: 0.54.1 -> 0.82.0
Date: Sun, 22 Oct 2023 18:01:50 +0000
Message-ID: <262424.rc1367946354@nixpkgs.nixlore.dev>
In-Reply-To: <262424.rc1367942091@nixpkgs.nixlore.dev>
References: <262424@nixpkgs.nixlore.dev> <262424.rc1367942091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262424#discussion_r1367946354
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -1,97 +1,133 @@
> [...]
> +      runHook postInstall
> +    '';
> 
>    meta = with lib; {
>      description = "An app runtime based on Chromium and node.js";
>      homepage = "https://nwjs.io/";
> -    platforms = ["i686-linux" "x86_64-linux"];
> +    platforms = [ "i686-linux" "x86_64-linux" ];

Makes sense 😊

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nwjs: 0.54.1 -> 0.82.0
Date: Tue, 05 Dec 2023 23:13:42 +0000
Message-ID: <262424.rc1416386459@nixpkgs.nixlore.dev>
In-Reply-To: <262424.patch.b4c8a38c0fc6@nixpkgs.nixlore.dev>
References: <262424@nixpkgs.nixlore.dev> <262424.patch.b4c8a38c0fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262424#discussion_r1416386459
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -1,98 +1,134 @@
> [...]
>    meta = with lib; {
>      description = "An app runtime based on Chromium and node.js";
>      homepage = "https://nwjs.io/";
> -    platforms = ["i686-linux" "x86_64-linux"];
> -    maintainers = [ maintainers.offline ];
> +    platforms = [ "i686-linux" "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    maintainers = [ maintainers.mikaelfangel ];

`mainProgram = "nw";`

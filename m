From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockutil: 3.0.2 -> 3.1.3 and refactor to build from source
Date: Mon, 04 Mar 2024 04:38:08 +0000
Message-ID: <293032.rc1510579391@nixpkgs.nixlore.dev>
In-Reply-To: <293032.rc1510365142@nixpkgs.nixlore.dev>
References: <293032@nixpkgs.nixlore.dev> <293032.rc1510365142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293032#discussion_r1510579391
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
> @@ -1,37 +1,55 @@
> [...]
>      runHook postInstall
>    '';
>  
>    meta = with lib; {
>      description = "Tool for managing dock items";
>      homepage = "https://github.com/kcrawford/dockutil";
>      license = licenses.asl20;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

✅ Done

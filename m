From: "thedaringdev" <thedaringdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Brave: add arm64 support
Date: Fri, 22 Mar 2024 21:13:55 +0000
Message-ID: <298042.rc1536230202@nixpkgs.nixlore.dev>
In-Reply-To: <298042.rc1535601980@nixpkgs.nixlore.dev>
References: <298042@nixpkgs.nixlore.dev> <298042.rc1535601980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298042#discussion_r1536230202
X-GitHub-Login: thedaringdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
> @@ -1,214 +1,5 @@
> [...]
> -    '';
> -    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> -    license = licenses.mpl20;
> -    maintainers = with maintainers; [ uskudnik rht jefflabonte nasirhm buckley310 ];
> -    platforms = [ "x86_64-linux" ];
> -    mainProgram = "brave";
> -  };
> +{ hostPlatform, callPackage }: {

I understand, this will also eliminate the need for the `brave*.nix` files.

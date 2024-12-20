From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zed-editor: 0.165.4 -> 0.166.1
Date: Fri, 20 Dec 2024 13:29:32 +0000
Message-ID: <356757.rc1893942370@nixpkgs.nixlore.dev>
In-Reply-To: <356757.rc1893936164@nixpkgs.nixlore.dev>
References: <356757@nixpkgs.nixlore.dev> <356757.rc1893936164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356757#discussion_r1893942370
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
> @@ -0,0 +1,298 @@
> [...]
> +    homepage = "https://github.com/livekit/rust-sdks/";
> +    license = licenses.bsd3;
> +    maintainers = with lib.maintainers; [
> +      WeetHet
> +      niklaskorz
> +    ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +  };

isn't the point of the `with lib;` to not need those?

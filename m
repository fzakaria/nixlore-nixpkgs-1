From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop-source: build ringrtc & webrtc from source
Date: Tue, 08 Apr 2025 17:07:58 +0000
Message-ID: <397112.rc2033672704@nixpkgs.nixlore.dev>
In-Reply-To: <397112.rc2033613334@nixpkgs.nixlore.dev>
References: <397112@nixpkgs.nixlore.dev> <397112.rc2033613334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397112#discussion_r2033672704
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-source/ringrtc.nix b/pkgs/by-name/si/signal-desktop-source/ringrtc.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/signalapp/ringrtc";
> +    description = "RingRTC library used by Signal";
> +    license = lib.licenses.agpl3Only;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    platforms = lib.platforms.unix;

That is a limitation from their build scripts and only providing all the prebuilts for those platforms. Of course I can't guarantee it, but I see a possibility that it would also work on freebsd for example.

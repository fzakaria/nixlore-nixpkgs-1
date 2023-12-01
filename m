From: "mgdelacroix" <mgdelacroix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit: init at 1.5.1
Date: Fri, 01 Dec 2023 19:52:41 +0000
Message-ID: <271503.rc1412515578@nixpkgs.nixlore.dev>
In-Reply-To: <271503.rc1412501287@nixpkgs.nixlore.dev>
References: <271503@nixpkgs.nixlore.dev> <271503.rc1412501287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271503#discussion_r1412515578
X-GitHub-Login: mgdelacroix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit/package.nix b/pkgs/by-name/li/livekit/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  postInstall = "mv $out/bin/server $out/bin/livekit-server";
> +
> +  meta = with lib; {
> +    description = "End-to-end stack for WebRTC. SFU media server and SDKs";
> +    homepage = "https://livekit.io/";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ mgdelacroix ];

Added in [604ddde](https://github.com/NixOS/nixpkgs/pull/271503/commits/604ddde79bbfe19bc4e2c745bdac712ae4cb031f), PTAL

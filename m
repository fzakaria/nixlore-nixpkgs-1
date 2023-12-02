From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit: init at 1.5.1
Date: Sat, 02 Dec 2023 01:44:10 +0000
Message-ID: <271503.rc1412698094@nixpkgs.nixlore.dev>
In-Reply-To: <271503.patch.a9922f4dc1da@nixpkgs.nixlore.dev>
References: <271503@nixpkgs.nixlore.dev> <271503.patch.a9922f4dc1da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271503#discussion_r1412698094
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit/package.nix b/pkgs/by-name/li/livekit/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  postInstall = "mv $out/bin/server $out/bin/livekit-server";
> +
> +  meta = with lib; {
> +    description = "End-to-end stack for WebRTC. SFU media server and SDKs";
> +    homepage = "https://livekit.io/";
> +    mainProgram = "livekit-server";
> +    license = with licenses; [ asl20 ];

```suggestion
    license = licenses.asl20;
```

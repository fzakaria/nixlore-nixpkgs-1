From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop-source: build ringrtc & webrtc from source
Date: Wed, 14 May 2025 08:11:16 +0000
Message-ID: <397112.rc2088341470@nixpkgs.nixlore.dev>
In-Reply-To: <397112.patch.b7a194413f76@nixpkgs.nixlore.dev>
References: <397112@nixpkgs.nixlore.dev> <397112.patch.b7a194413f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397112#discussion_r2088341470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-source/webrtc-sources.json b/pkgs/by-name/si/signal-desktop-source/webrtc-sources.json
> @@ -0,0 +1,364 @@
> +{
> +    "src": {
> +        "args": {
> +            "hash": "sha256-xKv606lqGgC27sf5WVPxkVRI5wixmRxQvOs1+pgORxc=",
> +            "owner": "signalapp",
> +            "repo": "webrtc",
> +            "rev": "6834g"

Using a short sha here is not suitable for long term and 5 characters can easily cause a (forced) conflict where github will return a 404.

Actually this is a tag 🧐 , so we need to use tag instead of rev https://github.com/signalapp/webrtc/releases/tag/6834g

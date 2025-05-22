From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] livekit-ingress: init
Date: Thu, 22 May 2025 15:56:58 +0000
Message-ID: <409757.rc2102906408@nixpkgs.nixlore.dev>
In-Reply-To: <409757.patch.258237697456@nixpkgs.nixlore.dev>
References: <409757@nixpkgs.nixlore.dev> <409757.patch.258237697456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409757#discussion_r2102906408
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-ingress/package.nix b/pkgs/by-name/li/livekit-ingress/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    gst-libav
> +  ];
> +
> +  # there are no actual tests, and we don't need to spend
> +  # another 5 minutes of cgo to figure that out
> +  doCheck = false;
> +
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/livekit/ingress/releases/tag/${src.tag}";
```

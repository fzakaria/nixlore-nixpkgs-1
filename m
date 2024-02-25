From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homepage-dashboard: support local icons
Date: Sun, 25 Feb 2024 17:22:15 +0000
Message-ID: <291208.rc1501862692@nixpkgs.nixlore.dev>
In-Reply-To: <291208.rc1501785954@nixpkgs.nixlore.dev>
References: <291208@nixpkgs.nixlore.dev> <291208.rc1501785954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291208#discussion_r1501862692
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
> @@ -9,8 +9,23 @@
>  , fetchpatch
>  , makeBinaryWrapper
>  , nixosTests
> +, enableLocalIcons ? true

I checked the size difference (with/without enableLocalIcons):

```
$ du -sch /nix/store/lc2rhwm506xss00fi1mfch4xg5j169jw-homepage-dashboard-0.8.8 /nix/store/p4zxf7z2ybxv0sdiwixxwl1r0sf5fa92-homepage-dashboard-0.8.8
100M    /nix/store/lc2rhwm506xss00fi1mfch4xg5j169jw-homepage-dashboard-0.8.8
55M     /nix/store/p4zxf7z2ybxv0sdiwixxwl1r0sf5fa92-homepage-dashboard-0.8.8
```

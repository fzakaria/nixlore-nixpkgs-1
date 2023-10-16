From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 2.1.1 -> 2.1.2
Date: Mon, 16 Oct 2023 04:46:32 +0000
Message-ID: <261263.rc1360099718@nixpkgs.nixlore.dev>
In-Reply-To: <261263.patch.3ec56f6636c2@nixpkgs.nixlore.dev>
References: <261263@nixpkgs.nixlore.dev> <261263.patch.3ec56f6636c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261263#discussion_r1360099718
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
> @@ -65,8 +71,10 @@ in buildGoModule rec {
>        updates to configuration when there is new code to deploy.
>      '';
>      homepage = "https://fluxcd.io";
> +    downloadPage = "https://github.com/fluxcd/flux2/releases/tag/v${version}";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ bryanasdev000 jlesquembre ];
> +    platforms = platforms.all;

```suggestion
```

It is automatically set by  `buildGoModule` (especially because not `all` platforms can run Go).

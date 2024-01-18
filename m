From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/suwayomi-server: init at 0.7.0
Date: Thu, 18 Jan 2024 23:34:47 +0000
Message-ID: <281871.rc1458084838@nixpkgs.nixlore.dev>
In-Reply-To: <281871.patch.4133bb1bb082@nixpkgs.nixlore.dev>
References: <281871@nixpkgs.nixlore.dev> <281871.patch.4133bb1bb082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281871#discussion_r1458084838
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.md b/nixos/modules/services/web-apps/suwayomi-server.md
> @@ -0,0 +1,108 @@
> [...]
> +By default, the module will execute Suwayomi-Server backend and web UI:
> +
> +```nix
> +{ ... }:
> +
> +{
> +  services.suwayomi-server = {
> +    enable = true

I think this might be the reason why it's currently failing?

```suggestion
    enable = true;
```

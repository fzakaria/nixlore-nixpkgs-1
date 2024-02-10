From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sat, 10 Feb 2024 16:49:21 +0000
Message-ID: <287565.rc1485197342@nixpkgs.nixlore.dev>
In-Reply-To: <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1485197342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pingvin-share.md b/nixos/modules/services/web-apps/pingvin-share.md
> @@ -0,0 +1,86 @@
> [...]
> +
> +{
> +  services-pingvin-share = {
> +    enable = true;
> +
> +    openFirewall = true;
> +
> +    settings.dataDir = "/var/lib/data/share";

The default works just as good and we shouldn't create the impression here, that people need to set the data directory

```suggestion
```

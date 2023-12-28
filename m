From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Thu, 28 Dec 2023 02:16:20 +0000
Message-ID: <276866.rc1437332912@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1437332912
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,296 @@
> [...]
> +  bupstash = "${cfg.package}/bin/bupstash";
> +  defaultUser = "bupstash-server";
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.thubrecht ];
> +
> +  options.services.bupstash = {
> +    enable = mkEnableOption "bupstash backup service.";

```suggestion
    enable = mkEnableOption "bupstash backup service";
```

The `.` will be added automatically.

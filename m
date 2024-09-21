From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/siyuan: init module
Date: Sat, 21 Sep 2024 12:28:43 +0000
Message-ID: <323617.rc1769548680@nixpkgs.nixlore.dev>
In-Reply-To: <323617.patch.069f13578d83@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev> <323617.patch.069f13578d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617#discussion_r1769548680
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/siyuan.nix b/nixos/modules/services/web-apps/siyuan.nix
> @@ -0,0 +1,79 @@
> [...]
> +  cfg = config.services.siyuan;
> +  username = "siyuan";
> +  workingDirectory = "/var/lib/siyuan";
> +in
> +
> +{
> +  options.services.siyuan = {
> +    enable = mkEnableOption "the Siyuan service";

```suggestion
    enable = mkEnableOption "the SiYuan service";
```

I think the official name of the package has an upper case `Y`.
This is not the only place where it should be replaced, there are more below this.

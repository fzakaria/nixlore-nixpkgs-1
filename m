From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mediasynclite: init at 0.4.2
Date: Thu, 23 May 2024 15:42:10 +0000
Message-ID: <294716.rc1611929836@nixpkgs.nixlore.dev>
In-Reply-To: <294716.patch.df2ce7d0b65b@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev> <294716.patch.df2ce7d0b65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716#discussion_r1611929836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "mediasynclite";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "iBroadcastMediaServices";
> +    repo = "MediaSyncLiteLinux";
> +    rev = version;
> +    hash = "sha256-mS2e6zZutSEAr5gCS58t0Nzg8dCJgn/yoFMmbgnIM2I=";

```suggestion
    hash = "sha256-ToSkR6tPJMBCcj1NUBAywKjCAPlpmh+ngIopFrT2PIA=";
```

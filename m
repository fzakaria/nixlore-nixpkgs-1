From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: init at 1.4.15
Date: Wed, 28 Feb 2024 22:49:45 +0000
Message-ID: <291443.rc1506769524@nixpkgs.nixlore.dev>
In-Reply-To: <291443.patch.58199db3877e@nixpkgs.nixlore.dev>
References: <291443@nixpkgs.nixlore.dev> <291443.patch.58199db3877e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291443#discussion_r1506769524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  "ATEXT.tx"
> +  "ISM.tx"
> +  "RText.tx"
> +  "SCENEOE.tx"
> +  "TD_DbEntities.tx"
> +  "TD_DbIO.tx"
> +  "WipeOut.tx"
> +   ];

```suggestion
  # can't find anything on the internet about these files, no clue what they do
  autoPatchelfIgnoreMissingDeps = [
    "ACCAMERA.tx"
    "AcMPolygonObj15.tx"
    "ATEXT.tx"
    "ISM.tx"
    "RText.tx"
    "SCENEOE.tx"
    "TD_DbEntities.tx"
    "TD_DbIO.tx"
    "WipeOut.tx"
   ];
```

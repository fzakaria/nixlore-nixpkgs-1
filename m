From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: init at 1.4.15
Date: Wed, 28 Feb 2024 22:49:55 +0000
Message-ID: <291443.rc1506769681@nixpkgs.nixlore.dev>
In-Reply-To: <291443.rc1506346847@nixpkgs.nixlore.dev>
References: <291443@nixpkgs.nixlore.dev> <291443.rc1506346847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291443#discussion_r1506769681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  "AcMPolygonObj15.tx"
> +  "ATEXT.tx"
> +  "ISM.tx"
> +  "RText.tx"
> +  "SCENEOE.tx"
> +  "TD_DbEntities.tx"
> +  "TD_DbIO.tx"
> +  "WipeOut.tx"

those seem to be false positives because of some kind of bug

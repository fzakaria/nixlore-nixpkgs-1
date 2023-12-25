From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_29: init at 1.29.0
Date: Mon, 25 Dec 2023 12:58:26 +0000
Message-ID: <276067.rc1436084975@nixpkgs.nixlore.dev>
In-Reply-To: <276067.patch.d31efc291a7d@nixpkgs.nixlore.dev>
References: <276067@nixpkgs.nixlore.dev> <276067.patch.d31efc291a7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276067#discussion_r1436084975
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33015,7 +33015,7 @@ with pkgs;
>    };
>    inherit (callPackage ../applications/networking/cluster/k3s {
>      buildGoModule = buildGo120Module;
> -  }) k3s_1_26 k3s_1_27 k3s_1_28;
> +  }) k3s_1_26 k3s_1_27 k3s_1_28 k3s_1_29;

k3s 1.29 is built with Go `1.21`.
https://github.com/k3s-io/k3s/blob/v1.29.0%2Bk3s1/go.mod#L3

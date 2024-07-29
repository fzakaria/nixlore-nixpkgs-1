From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: add airgap images to passthru attributes
Date: Mon, 29 Jul 2024 11:01:37 +0000
Message-ID: <330838.rc1695021184@nixpkgs.nixlore.dev>
In-Reply-To: <330838.rc1694961877@nixpkgs.nixlore.dev>
References: <330838@nixpkgs.nixlore.dev> <330838.rc1694961877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330838#discussion_r1695021184
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -351,12 +351,16 @@ in
>              sha256 = "0imblp0kw9vkcr7sp962jmj20fpmb3hvd3hmf4cs4x04klnq3k90";
>              finalImageTag = "21.1.2-debian-11-r0";
>            })
> +
> +          config.services.k3s.package.airgapImagesAmd64

AFAIK this makes no difference. I get the same store path when building `k3s.airgapImagesAmd64` and `k3s.passthru.airgapImagesAmd64`

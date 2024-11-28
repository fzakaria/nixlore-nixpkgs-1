From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer, singularity: fix the update instructions in the comment
Date: Thu, 28 Nov 2024 05:31:30 +0000
Message-ID: <359528.rc1861528459@nixpkgs.nixlore.dev>
In-Reply-To: <359528.rc1860891418@nixpkgs.nixlore.dev>
References: <359528@nixpkgs.nixlore.dev> <359528.rc1860891418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359528#discussion_r1861528459
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -14,8 +14,8 @@
>  }:
>  
>  let
> -  # Workaround for vendor-related attributes not overridable (#86349)
> -  # should be removed when the issue is resolved
> +  # Backward compatibility layer for the obsolete workaround of #86349

Addressed.

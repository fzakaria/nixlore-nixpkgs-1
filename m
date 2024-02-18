From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [23.11] nomad_1_5: 1.5.12 -> 1.5.15, nomad_1_6: 1.6.5 -> 1.6.8
Date: Sun, 18 Feb 2024 19:31:42 +0000
Message-ID: <289804.rc1493830215@nixpkgs.nixlore.dev>
In-Reply-To: <289804.patch.17a4160a1a6b@nixpkgs.nixlore.dev>
References: <289804@nixpkgs.nixlore.dev> <289804.patch.17a4160a1a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289804#discussion_r1493830215
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
> @@ -38,9 +38,10 @@ let
>        '';
>  
>        meta = with lib; {
> +        inherit knownVulnerabilities;
>          homepage = "https://www.nomadproject.io/";
>          description = "A Distributed, Highly Available, Datacenter-Aware Scheduler";
> -        license = licenses.mpl20;
> +        license = licenses.bsl11;

1.4 is still mpl 2.0

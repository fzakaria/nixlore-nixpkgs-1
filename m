From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [23.11] nomad_1_5: 1.5.12 -> 1.5.15, nomad_1_6: 1.6.5 -> 1.6.8
Date: Sun, 18 Feb 2024 20:21:43 +0000
Message-ID: <289804.rc1493837792@nixpkgs.nixlore.dev>
In-Reply-To: <289804.rc1493830215@nixpkgs.nixlore.dev>
References: <289804@nixpkgs.nixlore.dev> <289804.rc1493830215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289804#discussion_r1493837792
X-GitHub-Login: risicle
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

Ah damn I was hoping to avoid the bother of adding a passthrough mechanism.

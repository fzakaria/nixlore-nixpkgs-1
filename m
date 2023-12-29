From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonobuoy: update metadata, add update script and version test
Date: Fri, 29 Dec 2023 18:10:40 +0000
Message-ID: <273307.rc1438360592@nixpkgs.nixlore.dev>
In-Reply-To: <273307.patch.c461d39b6d8c@nixpkgs.nixlore.dev>
References: <273307@nixpkgs.nixlore.dev> <273307.patch.c461d39b6d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273307#discussion_r1438360592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
> @@ -27,10 +28,18 @@ buildGoModule rec {
> [...]
> +  };
> +
>    meta = with lib; {
>      description = ''
> -      Diagnostic tool that makes it easier to understand the
> -      state of a Kubernetes cluster.
> +      Diagnostic tool that makes it easier to understand the state of a Kubernetes cluster
>      '';

We could write that to one line to emphasize that it should be short.

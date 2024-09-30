From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubecolor: add shell completion support
Date: Mon, 30 Sep 2024 10:52:34 +0000
Message-ID: <345483.rc1780889484@nixpkgs.nixlore.dev>
In-Reply-To: <345483.patch.994582bd5d00@nixpkgs.nixlore.dev>
References: <345483@nixpkgs.nixlore.dev> <345483.patch.994582bd5d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345483#discussion_r1780889484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubecolor/default.nix b/pkgs/applications/networking/cluster/kubecolor/default.nix
> @@ -19,6 +19,25 @@ buildGoModule rec {
>      "."
>    ];
>  
> +  nativeBuildInputs = [ installShellFiles ];

```suggestion
  nativeBuildInputs = [ installShellFiles ];

```

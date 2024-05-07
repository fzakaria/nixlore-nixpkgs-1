From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: add k3s label
Date: Tue, 07 May 2024 16:14:49 +0000
Message-ID: <309867.rc1592751520@nixpkgs.nixlore.dev>
In-Reply-To: <309867.rc1592750973@nixpkgs.nixlore.dev>
References: <309867@nixpkgs.nixlore.dev> <309867.rc1592750973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309867#discussion_r1592751520
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -113,6 +113,13 @@
> [...]
>          - pkgs/applications/editors/jupyter/**/*
>  
> +"6.topic: k3s":
> +  - any:
> +    - changed-files:
> +      - any-glob-to-any-file:
> +        - pkgs/applications/networking/cluster/k3s/**/*
> +        - nixos/tests/k3s/**/*

Thanks. Totally missed that. (I know about the directory, it might be brain damage on my side. lol)

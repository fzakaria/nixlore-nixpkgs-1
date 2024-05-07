From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github: add k3s label
Date: Tue, 07 May 2024 16:14:20 +0000
Message-ID: <309867.rc1592750973@nixpkgs.nixlore.dev>
In-Reply-To: <309867.patch.cdc46168b417@nixpkgs.nixlore.dev>
References: <309867@nixpkgs.nixlore.dev> <309867.patch.cdc46168b417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309867#discussion_r1592750973
X-GitHub-Login: Aleksanaa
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

```suggestion
        - nixos/tests/k3s/**/*
        - nixos/modules/services/cluster/k3s/**/*
```

Well idk what `/**/*` means, but remember to include this directory

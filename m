From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-workflows: remove unused staticfiles
Date: Sun, 13 Jul 2025 13:32:51 +0000
Message-ID: <423982.rc2203393003@nixpkgs.nixlore.dev>
In-Reply-To: <423982.rc2203374921@nixpkgs.nixlore.dev>
References: <423982@nixpkgs.nixlore.dev> <423982.rc2203374921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423982#discussion_r2203393003
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
> @@ -62,8 +33,6 @@ buildGoModule rec {
>    preBuild = ''
>      mkdir -p ui/dist/app
>      echo "Built without static files" > ui/dist/app/index.html

Per https://github.com/argoproj/argo-workflows/blob/78ba6eae2674247782edd39e941175652280e956/ui/embed.go#L9
The `dist/app` directory is required for building Argo Workflows, and `index.html` serves as an info page for this package right now.

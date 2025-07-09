From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helmPlugins.helm-diff: 3.12.2 -> 3.12.3
Date: Wed, 09 Jul 2025 12:53:07 +0000
Message-ID: <423677.rc2194963074@nixpkgs.nixlore.dev>
In-Reply-To: <423677.patch.cf557c6c0c23@nixpkgs.nixlore.dev>
References: <423677@nixpkgs.nixlore.dev> <423677.patch.cf557c6c0c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423677#discussion_r2194963074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-diff.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-diff.nix
> @@ -6,16 +6,16 @@
> [...]
>  buildGoModule rec {
>    pname = "helm-diff";
> -  version = "3.12.2";
> +  version = "3.12.3";
>  
>    src = fetchFromGitHub {
>      owner = "databus23";
>      repo = pname;

```suggestion
    repo = "helm-diff";
```

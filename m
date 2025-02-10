From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-controller-tools: 0.17.1 -> 0.17.2
Date: Mon, 10 Feb 2025 16:38:35 +0000
Message-ID: <380899.rc1949487548@nixpkgs.nixlore.dev>
In-Reply-To: <380899.patch.c4a4c795a257@nixpkgs.nixlore.dev>
References: <380899@nixpkgs.nixlore.dev> <380899.patch.c4a4c795a257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380899#discussion_r1949487548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubernetes-controller-tools/package.nix b/pkgs/by-name/ku/kubernetes-controller-tools/package.nix
> @@ -6,16 +6,16 @@
> [...]
>  buildGoModule rec {
>    pname = "controller-tools";
> -  version = "0.17.1";
> +  version = "0.17.2";
>  
>    src = fetchFromGitHub {
>      owner = "kubernetes-sigs";
>      repo = pname;

```suggestion
    repo = "controller-tools";
```

From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-node-shell: 1.8.1 -> 1.10.1
Date: Fri, 19 Jan 2024 16:37:43 +0000
Message-ID: <282090.rc1459311593@nixpkgs.nixlore.dev>
In-Reply-To: <282090.patch.cce595290414@nixpkgs.nixlore.dev>
References: <282090@nixpkgs.nixlore.dev> <282090.patch.cce595290414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282090#discussion_r1459311593
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix b/pkgs/applications/networking/cluster/kubectl-node-shell/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "kvaps";
>      repo = "kubectl-node-shell";
>      rev = "v${version}";
> -    sha256 = "sha256-ZVLL++QTc4fvOTsFfaWVad/jj4EqPiZUpL7HsMb2AdE=";
> +    sha256 = "sha256-UH5honeaFkz6348Jc/IeQIZyBX1qvT1/9YZOP4IuFBc=";

```suggestion
    hash = "sha256-UH5honeaFkz6348Jc/IeQIZyBX1qvT1/9YZOP4IuFBc=";
```

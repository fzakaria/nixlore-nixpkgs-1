From: "RamReso" <RamReso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-ktop: remove duplicate
Date: Thu, 30 Jul 2026 10:12:43 +0000
Message-ID: <374336.rc3681851414@nixpkgs.nixlore.dev>
In-Reply-To: <374336.patch.38b07bd7158c@nixpkgs.nixlore.dev>
References: <374336@nixpkgs.nixlore.dev> <374336.patch.38b07bd7158c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374336#discussion_r3681851414
X-GitHub-Login: RamReso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-ktop/package.nix b/pkgs/by-name/ku/kubectl-ktop/package.nix
> @@ -28,13 +28,23 @@ buildGoModule (finalAttrs: {
>  
>    postInstall = ''
>      ln -s $out/bin/ktop $out/bin/kubectl-ktop
> +    rm $out/bin/hack

```suggestion
```

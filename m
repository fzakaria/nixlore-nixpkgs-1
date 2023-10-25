From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop poetry2nix
Date: Wed, 25 Oct 2023 13:42:45 +0000
Message-ID: <263308.rc1371788579@nixpkgs.nixlore.dev>
In-Reply-To: <263308.patch.3f2deb9e98a7@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev> <263308.patch.3f2deb9e98a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308#discussion_r1371788579
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nixops/unwrapped.nix b/pkgs/applications/networking/cluster/nixops/unwrapped.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "nixops" ];
> +
> +  passthru.tests.nixops = nixosTests.nixops.unstable;
> +
> +  meta = with lib; {
> +    description = "NixOps is a tool for deploying to NixOS machines in a network or cloud";

```suggestion
    description = "Tool for deploying to NixOS machines in a network or cloud";
```

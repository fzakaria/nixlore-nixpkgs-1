From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxcd-operator: init at 0.19.0
Date: Wed, 23 Apr 2025 19:40:48 +0000
Message-ID: <401176.rc2056770287@nixpkgs.nixlore.dev>
In-Reply-To: <401176.patch.869aae7927e4@nixpkgs.nixlore.dev>
References: <401176@nixpkgs.nixlore.dev> <401176.patch.869aae7927e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401176#discussion_r2056770287
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxcd-operator/package.nix b/pkgs/by-name/fl/fluxcd-operator/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    homepage = "https://fluxcd.control-plane.io/operator/";
> +    downloadPage = "https://github.com/controlplaneio-fluxcd/flux-operator";
> +    longDescription = ''
> +      The Flux Operator is a Kubernetes CRD controller that manages the lifecycle of CNCF Flux CD
> +      and the ControlPlane enterprise distribution. The operator extends Flux with self-service
> +      capabilities and preview environments for GitLab and GitHub pull requests testing.
> +    '';
> +    changelog = "https://github.com/controlplaneio-fluxcd/flux-operator/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/controlplaneio-fluxcd/flux-operator/releases/tag/v${finalAttrs.version}";
```

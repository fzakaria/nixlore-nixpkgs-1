From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-fuzzy: init at 1.9.0
Date: Sat, 02 Nov 2024 18:48:40 +0000
Message-ID: <349623.rc1826661791@nixpkgs.nixlore.dev>
In-Reply-To: <349623.patch.86739c1a92c6@nixpkgs.nixlore.dev>
References: <349623@nixpkgs.nixlore.dev> <349623.patch.86739c1a92c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349623#discussion_r1826661791
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-fuzzy/package.nix b/pkgs/by-name/ku/kubectl-fuzzy/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = kubectl-fuzzy;
> +    command = "kubectl-fuzzy version || true"; # mask non-zero return code if no kubeconfig present
> +    version = "v${version}";
> +  };
> +
> +  meta = {
> +    description = "Use fzf-like fuzzy finder to search Kubernetes resources.";

```suggestion
    description = "Fzf-like fuzzy finder to search Kubernetes resources";
```

From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-fuzzy: init at 1.9.0
Date: Sun, 20 Oct 2024 10:39:55 +0000
Message-ID: <349623.rc1807767097@nixpkgs.nixlore.dev>
In-Reply-To: <349623.patch.86739c1a92c6@nixpkgs.nixlore.dev>
References: <349623@nixpkgs.nixlore.dev> <349623.patch.86739c1a92c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349623#discussion_r1807767097
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-fuzzy/package.nix b/pkgs/by-name/ku/kubectl-fuzzy/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Use fzf-like fuzzy finder to search Kubernetes resources.";
> +    mainProgram = "kubectl-fuzzy";
> +    homepage = "https://github.com/d-kuro/kubectl-fuzzy";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ DrRuhe ];
> +  };

```suggestion
  meta = {
    description = "Use fzf-like fuzzy finder to search Kubernetes resources.";
    mainProgram = "kubectl-fuzzy";
    homepage = "https://github.com/d-kuro/kubectl-fuzzy";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ DrRuhe ];
  };
```
See #208242

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-ai: init at v0.0.9
Date: Sat, 17 May 2025 16:05:59 +0000
Message-ID: <408030.rc2094156621@nixpkgs.nixlore.dev>
In-Reply-To: <408030.patch.efcebff826d9@nixpkgs.nixlore.dev>
References: <408030@nixpkgs.nixlore.dev> <408030.patch.efcebff826d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408030#discussion_r2094156621
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-ai/package.nix b/pkgs/by-name/ku/kubectl-ai/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "AI powered Kubernetes Assistant";
> +    homepage = "https://github.com/GoogleCloudPlatform/kubectl-ai";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ pilz ];
> +    mainProgram = "kubectl-ai";

```suggestion
    mainProgram = "kubectl-ai";
    knownVulnerabilities = [ "An LLM producing questionable commands to be run with only marginal review is potentially dangerous." ];
```

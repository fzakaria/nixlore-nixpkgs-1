From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-graph: init at 0.7.0, add maintainer rksm
Date: Sat, 02 Nov 2024 22:14:11 +0000
Message-ID: <348297.rc1826862827@nixpkgs.nixlore.dev>
In-Reply-To: <348297.patch.9b7877aa1fc7@nixpkgs.nixlore.dev>
References: <348297@nixpkgs.nixlore.dev> <348297.patch.9b7877aa1fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348297#discussion_r1826862827
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-graph/package.nix b/pkgs/by-name/ku/kubectl-graph/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-5N1eC8J0nHEgFUCHEn5b3kUDj6MWejouQBKkdJKsaAo=";
> +  };
> +
> +  vendorHash = "sha256-fvn+CoOyMRjsIemMRXitMjTlbbhjrlDIHu398b4/ZZ0=";
> +
> +  meta = {
> +    description = "kubectl plugin to visualize Kubernetes resources and relationships";

```suggestion
    description = "Kubectl plugin to visualize Kubernetes resources and relationships";
```

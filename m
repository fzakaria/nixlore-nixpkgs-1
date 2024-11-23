From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-kcp: init at 0.26.0
Date: Sat, 23 Nov 2024 11:21:19 +0000
Message-ID: <357444.rc1855175118@nixpkgs.nixlore.dev>
In-Reply-To: <357444@nixpkgs.nixlore.dev>
References: <357444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357444#discussion_r1855175118
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kcp/default.nix b/pkgs/applications/networking/cluster/kcp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    # NOTE: Once the go.mod version is pulled in, the version info here needs
> +    # to be also updated.
> +    version = "v${version}";
> +  };
> +
> +  meta = {
> +    homepage = "https://kcp.io";
> +    description = "Kubernetes-like control planes for form-factors and use-cases beyond Kubernetes and container workloads.";

```suggestion
    description = "Kubernetes-like control planes for form-factors and use-cases beyond Kubernetes and container workloads";
```

From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-graph: init at 0.7.0, add maintainer rksm
Date: Wed, 16 Oct 2024 14:01:31 +0000
Message-ID: <348297.rc1803173933@nixpkgs.nixlore.dev>
In-Reply-To: <348297.patch.9b7877aa1fc7@nixpkgs.nixlore.dev>
References: <348297@nixpkgs.nixlore.dev> <348297.patch.9b7877aa1fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348297#discussion_r1803173933
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-graph/package.nix b/pkgs/by-name/ku/kubectl-graph/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-5N1eC8J0nHEgFUCHEn5b3kUDj6MWejouQBKkdJKsaAo=";
> +  };
> +
> +  vendorHash = "sha256-fvn+CoOyMRjsIemMRXitMjTlbbhjrlDIHu398b4/ZZ0=";
> +
> +  meta = with lib; {
> +    description = "A kubectl plugin to visualize Kubernetes resources and relationships.";

```suggestion
    description = "kubectl plugin to visualize Kubernetes resources and relationships";
```

See https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-slice: init at 1.4.2
Date: Sat, 09 Aug 2025 09:25:56 +0000
Message-ID: <399375.rc2264629906@nixpkgs.nixlore.dev>
In-Reply-To: <399375.patch.aad059a6f6b9@nixpkgs.nixlore.dev>
References: <399375@nixpkgs.nixlore.dev> <399375.patch.aad059a6f6b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399375#discussion_r2264629906
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-slice/package.nix b/pkgs/by-name/ku/kubectl-slice/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-C9YxMP9MCKJXh3wQ1JoilpzI3nIH3LnsTeVPMzri5h8=";
> +  };
> +
> +  vendorHash = "sha256-Lly8gGLkpBAT+h1TJNkt39b5CCrn7xuVqrOjl7RWX7w=";
> +
> +  meta = {
> +    description = "Split multiple Kubernetes files into smaller files with ease.";

```suggestion
    description = "Split multiple Kubernetes files into smaller files with ease";
```
Not end with a period (or any punctuation for that matter).

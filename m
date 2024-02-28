From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Chainsaw
Date: Wed, 28 Feb 2024 05:18:10 +0000
Message-ID: <291892.rc1505373796@nixpkgs.nixlore.dev>
In-Reply-To: <291892.patch.303015c2f807@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev> <291892.patch.303015c2f807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892#discussion_r1505373796
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-s" "-w"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildVersion=v${version}"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildHash=${version}"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildTime=1970-01-01_00:00:00"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Chainsaw is a tool developed to run end to end tests in Kubernetes clusters.";

The majority of nixpkgs spell "end-to-end" with a hyphen.
```suggestion
    description = "Chainsaw is a tool developed to run end-to-end tests in Kubernetes clusters.";
```

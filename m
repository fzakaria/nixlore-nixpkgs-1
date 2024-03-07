From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Thu, 07 Mar 2024 21:01:14 +0000
Message-ID: <292144.rc1516817000@nixpkgs.nixlore.dev>
In-Reply-To: <292144.patch.a53c538ea810@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev> <292144.patch.a53c538ea810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#discussion_r1516817000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildHash=${version}"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildTime=1970-01-01_00:00:00"
> +  ];
> +
> +  doCheck = false; # requires running kubernetes
> +
> +  meta = with lib; {
> +    description = "Chainsaw is a tool developed to run end-to-end tests in Kubernetes clusters.";

```suggestion
    description = "Declarative approach to test Kubernetes operators and controllers";
```

The description should not repeat the package name, see contributing guide

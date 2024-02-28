From: "Sanskarzz" <Sanskarzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Chainsaw
Date: Wed, 28 Feb 2024 18:38:14 +0000
Message-ID: <291892.rc1506410032@nixpkgs.nixlore.dev>
In-Reply-To: <291892.rc1505382531@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev> <291892.rc1505382531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892#discussion_r1506410032
X-GitHub-Login: Sanskarzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildTime=1970-01-01_00:00:00"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Chainsaw is a tool developed to run end to end tests in Kubernetes clusters.";
> +    homepage = "https://github.com/kyverno/chainsaw";
> +    changelog = "https://github.com/kyverno/chainsaw/releases/tag/v${finalAttrs.version}";
> +    license = licenses.asl20;

As maintainer suggest We don't care about the list of adopters. Keep it simple ;)

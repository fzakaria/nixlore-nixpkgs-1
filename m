From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Thu, 29 Feb 2024 05:48:36 +0000
Message-ID: <292144.rc1507045620@nixpkgs.nixlore.dev>
In-Reply-To: <292144.patch.a53c538ea810@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev> <292144.patch.a53c538ea810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#discussion_r1507045620
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildTime=1970-01-01_00:00:00"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Chainsaw is a tool developed to run end-to-end tests in Kubernetes clusters.";
> +    longDescription = ''
> +      Chainsaw is meant to test Kubernetes operators work as expected by running a sequence of test steps for
> +      Creating resources and Asserting operators react (or not) the way they should

I think keeping the list formatting from the [Chainsaw intro page](https://kyverno.github.io/chainsaw/latest/intro/) helps with understanding what this is for:
```suggestion
      Chainsaw is meant to test Kubernetes operators work as expected by running a sequence of test steps for:
        * Creating resources
        * Asserting operators react (or not) the way they should
```

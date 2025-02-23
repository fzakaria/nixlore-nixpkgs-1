From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cross-seed: create outputDir on start and re-enable test
Date: Sun, 23 Feb 2025 18:28:53 +0000
Message-ID: <384570.rc1966852453@nixpkgs.nixlore.dev>
In-Reply-To: <384570.patch.500a8bb9d58d@nixpkgs.nixlore.dev>
References: <384570@nixpkgs.nixlore.dev> <384570.patch.500a8bb9d58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384570#discussion_r1966852453
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -294,6 +294,7 @@ in {
>    curl-impersonate = handleTest ./curl-impersonate.nix {};
>    custom-ca = handleTest ./custom-ca.nix {};
>    croc = handleTest ./croc.nix {};
> +  cross-seed = runTest ./cross-seed.nix {};

```suggestion
  cross-seed = runTest ./cross-seed.nix;
```

The test fails to evaluate.

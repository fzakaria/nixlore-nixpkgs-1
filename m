From: "fehnomenal" <fehnomenal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxlint: 0.16.9 -> 1.3.0
Date: Sun, 22 Jun 2025 16:27:56 +0000
Message-ID: <415723.rc2160397301@nixpkgs.nixlore.dev>
In-Reply-To: <415723.patch.9e1241970b79@nixpkgs.nixlore.dev>
References: <415723@nixpkgs.nixlore.dev> <415723.patch.9e1241970b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415723#discussion_r2160397301
X-GitHub-Login: fehnomenal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
> @@ -7,17 +7,17 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "web-infra-dev";
> +    owner = "oxc-project";
>      repo = "oxc";
> -    rev = "oxlint_v${version}";
> -    hash = "sha256-Q4qtyJc+2KvBENZi8F8UoMlbZ+ilhnIwMkca4YCFDtc=";
> +    tag = "oxlint_v${version}";
> +    hash = "sha256-67WUnSTjUR0yZ+4DbNLJP6srm0fsUBZBZ1IN8Hcyga8=";

```suggestion
    hash = "sha256-2VQ2jOtMPAGPtHLhKvA6EyY0SGGbs6dbqX9RoLkLebA=";
```

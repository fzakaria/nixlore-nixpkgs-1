From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 03:04:45 +0000
Message-ID: <336261.rc1787064160@nixpkgs.nixlore.dev>
In-Reply-To: <336261.patch.5695bf6cfe40@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.patch.5695bf6cfe40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1787064160
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/codeowners-validator/default.nix b/ci/codeowners-validator/default.nix
> @@ -0,0 +1,31 @@
> +{
> +  buildGoModule,
> +  fetchFromGitHub,
> +  fetchpatch,
> +}:
> +buildGoModule {
> +  name = "codeowners-validator";

The last release of `codeowners-validator` seems to have been in 2022. For longevity of this solution, it may be worthwhile to consider a fork, simply to ensure it gets regular updates, and we could include patches such as [the one you opened](https://github.com/mszostok/codeowners-validator/pull/222) without waiting for an unresponsive upstream

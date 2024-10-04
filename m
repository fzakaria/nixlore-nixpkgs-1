From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 17:00:50 +0000
Message-ID: <336261.rc1788005509@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1787064160@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1787064160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1788005509
X-GitHub-Login: infinisil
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

Yeah I've thought about this too. It would be even better if this entire alternate mechanism were implemented by the same codebase, instead of this hacky mess of two third-party tools and some shell scripts :laughing:

Let's keep that in mind for the future, but for now I think it's fine as is :)

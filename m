From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Thu, 10 Oct 2024 12:36:31 +0000
Message-ID: <336261.rc1795341508@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1787064160@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1787064160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1795341508
X-GitHub-Login: SuperSandro2000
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

Also it should set pname+version

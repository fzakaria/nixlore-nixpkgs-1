From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_miniz:_2.2.0_=E2=86=92_3.0.2?=
Date: Sun, 28 Apr 2024 03:12:36 +0000
Message-ID: <307371.rc1582003925@nixpkgs.nixlore.dev>
In-Reply-To: <307371.rc1582000888@nixpkgs.nixlore.dev>
References: <307371@nixpkgs.nixlore.dev> <307371.rc1582000888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307371#discussion_r1582003925
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miniz/default.nix b/pkgs/development/libraries/miniz/default.nix
> @@ -1,29 +1,40 @@
> [...]
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +
>    meta = with lib; {
>      description = "Single C source file zlib-replacement library";
>      homepage = "https://github.com/richgel999/miniz";
>      license = licenses.mit;
>      maintainers = with maintainers; [ astro ];
>      platforms = platforms.unix;

- Tracking issue:  https://github.com/NixOS/nixpkgs/issues/208242
- Best Practices: https://nix.dev/guides/best-practices#with-scopes
- A real-life bug: https://github.com/NixOS/nixpkgs/pull/295975
- A rather complicated real-life bug: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242

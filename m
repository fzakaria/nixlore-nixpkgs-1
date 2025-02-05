From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.scipy: disable another aarch64-darwin failing test
Date: Wed, 05 Feb 2025 07:01:51 +0000
Message-ID: <379352.rc1942340381@nixpkgs.nixlore.dev>
In-Reply-To: <379352.patch.a3e445a59a2c@nixpkgs.nixlore.dev>
References: <379352@nixpkgs.nixlore.dev> <379352.patch.a3e445a59a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379352#discussion_r1942340381
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -137,6 +137,8 @@ buildPythonPackage {
>      "hyp2f1_test_case47"
>      "hyp2f1_test_case3"
>      "test_uint64_max"

FYI: these are no longer broken except for `test_load_mat4_le`

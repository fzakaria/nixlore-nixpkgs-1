From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gudhi: 3.8.0 -> 3.9.0
Date: Sun, 04 Feb 2024 00:46:13 +0000
Message-ID: <279401.rc1477145883@nixpkgs.nixlore.dev>
In-Reply-To: <279401.patch.931f4506366c@nixpkgs.nixlore.dev>
References: <279401@nixpkgs.nixlore.dev> <279401.patch.931f4506366c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279401#discussion_r1477145883
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gudhi/default.nix b/pkgs/development/python-modules/gudhi/default.nix
> @@ -43,13 +42,22 @@ buildPythonPackage rec {
>      "-DPython_ADDITIONAL_VERSIONS=3"

Use `lib.cmake*`

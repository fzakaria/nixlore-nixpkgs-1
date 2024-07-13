From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.joblib: update and fix lscpu warning
Date: Sat, 13 Jul 2024 14:22:49 +0000
Message-ID: <322374.rc1676833410@nixpkgs.nixlore.dev>
In-Reply-To: <322374@nixpkgs.nixlore.dev>
References: <322374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322374#discussion_r1676833410
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/ignore_phys_cores_in_build_env.patch b/pkgs/development/python-modules/joblib/ignore_phys_cores_in_build_env.patch

This patch will also trigger in a nix-shell. Is it possible to instead stub/mock `lscpu` with a `writeScriptbin "lscpu" ''echo ...''`?

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 30 Nov 2023 03:35:21 +0000
Message-ID: <269356.rc1410116473@nixpkgs.nixlore.dev>
In-Reply-To: <269356.rc1406969438@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.rc1406969438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1410116473
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/release/release-attrpaths-superset.nix b/pkgs/test/release/release-attrpaths-superset.nix

Yeah but we really need ofborg to run it.  The whole goal is to prevent any future PRs from breaking what is being fixed here.

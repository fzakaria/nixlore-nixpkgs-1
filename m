From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Wed, 06 Dec 2023 20:01:51 +0000
Message-ID: <271597.c1843603739@nixpkgs.nixlore.dev>
In-Reply-To: <271597@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#issuecomment-1843603739
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it would be better to just expose a new mkDerivation helper (e.g. `buildPyprojectPackage`). I think within this context, it's simpler to expose the PEP-621terminology without having to compound it with the legacy behavior of `buildPythonPackage`.

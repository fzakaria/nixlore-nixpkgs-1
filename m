From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openal-soft: 1.24.2 -> 1.24.3, modernize
Date: Mon, 02 Jun 2025 12:39:37 +0000
Message-ID: <413216.r2888198740@nixpkgs.nixlore.dev>
In-Reply-To: <413216@nixpkgs.nixlore.dev>
References: <413216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413216#pullrequestreview-2888198740
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If you want to modernize, here are some other nice things you could do:
- Also use `lib.cmakeBool` in `cmakeFlags`.
- Add `passthru.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;`
- Add `meta.pkgConfigModules = [ "openal" ];`

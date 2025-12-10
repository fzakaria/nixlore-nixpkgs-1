From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeOverridablePythonPackage: simplify implementation and make compatible with `<pkg>.overrideAttrs`
Date: Wed, 10 Dec 2025 11:37:38 +0000
Message-ID: <267296.c3636669606@nixpkgs.nixlore.dev>
In-Reply-To: <267296@nixpkgs.nixlore.dev>
References: <267296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267296#issuecomment-3636669606
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's okay to backport this PR, especially after the `makeOverridablePythonAttrs` refactoring (https://github.com/NixOS/nixpkgs/pull/267296#discussion_r2452289710).

It should fix `<pkg>.overridePythonAttrs` and enable split tests implemented with `<pkg>.overrideAttrs` due to `buildPythonPackage`'s lack of fixed-point attribute support. PR #469544 is an example of such pattern.

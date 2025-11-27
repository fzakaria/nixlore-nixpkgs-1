From: "anttiharju" <anttiharju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcbuild.xcrun: issues in fallback handling
Date: Thu, 27 Nov 2025 15:49:33 +0000
Message-ID: <376958.c3586545389@nixpkgs.nixlore.dev>
In-Reply-To: <376958@nixpkgs.nixlore.dev>
References: <376958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376958#issuecomment-3586545389
X-GitHub-Login: anttiharju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using `nix-direnv` with [anttiharju/compare-changes@e733043](https://github.com/anttiharju/compare-changes/tree/e733043cc690262733462588148b5691112e7f61) and started seeing `warning: unhandled Platform key FamilyDisplayName` after the update to nixpkgs-25.11:

```sh
$ direnv reload
direnv: loading ~/anttiharju/compare-changes/.envrc
direnv: using flake
direnv: nix-direnv: Renewed cache
sync hooks: ✔️ (pre-commit, pre-push)
warning: unhandled Platform key FamilyDisplayName
```

From: "anttiharju" <anttiharju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcbuild.xcrun: issues in fallback handling
Date: Tue, 30 Dec 2025 17:54:27 +0000
Message-ID: <376958.c3700074921@nixpkgs.nixlore.dev>
In-Reply-To: <376958@nixpkgs.nixlore.dev>
References: <376958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376958#issuecomment-3700074921
X-GitHub-Login: anttiharju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue can be closed as done, not seeing the warning anymore:

```sh
antti@harju ~/a/compare-changes (main)> direnv reload
direnv: loading ~/anttiharju/compare-changes/.envrc
direnv: using flake
direnv: nix-direnv: Renewed cache
sync hooks: ✔️ (pre-commit, pre-push)
antti@harju ~/a/compare-changes (main)>
```

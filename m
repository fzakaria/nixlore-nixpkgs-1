From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 4.8.1 -> 5.0.0
Date: Tue, 24 Dec 2024 16:06:10 +0000
Message-ID: <367238.c2561259574@nixpkgs.nixlore.dev>
In-Reply-To: <367238@nixpkgs.nixlore.dev>
References: <367238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367238#issuecomment-2561259574
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updater script still fails to eval. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/367950

It still tries hard to pull in `5.1.0` (just like `nix-update`), but at least it does not delete the `package.nix` file when it fails.

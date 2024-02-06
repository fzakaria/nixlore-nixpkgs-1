From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tectonic: wrap with a correct --web-bundle
Date: Tue, 06 Feb 2024 10:17:48 +0000
Message-ID: <286615.c1929194356@nixpkgs.nixlore.dev>
In-Reply-To: <286615@nixpkgs.nixlore.dev>
References: <286615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286615#issuecomment-1929194356
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What changed in the last push?

Oh hey, sorry, I spotted some typos in the comments around here and fixed it:

https://github.com/NixOS/nixpkgs/pull/286615/files#diff-e963f4747faeb7832a0d155195f5e4e42ee375cc75dfacca6aecb3aa3786a6ebR36-R42

It is trivial (no nix expressions are changed).

**Update:** Result of `nixpkgs-review pr 286615` run on `x86_64-linux`

  2 packages built:

- tectonic
- tectonic-unwrapped

Result of `nixpkgs-review pr 286615` run on `x86_64-darwin`

  2 packages built:

- tectonic
- tectonic-unwrapped

**Update:** oh no, there is a `bundle.url -> bundleUrl` in `passthru.tests.workspace` that I missed... I will have to force push again, hopefully that would be all! @doronbehar

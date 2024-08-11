From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-gamble: init at 2.9.0
Date: Sun, 11 Aug 2024 22:20:01 +0000
Message-ID: <332592.c2282907313@nixpkgs.nixlore.dev>
In-Reply-To: <332592@nixpkgs.nixlore.dev>
References: <332592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332592#issuecomment-2282907313
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a package already have a `flake.nix` which expose `packages.<system>.<package-name>`

What is the recommended way of packaging ?

Do there is a way to reuse the flake output in `nixpkgs` ?

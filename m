From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] local-ai: better defaults and smaller closure size
Date: Sun, 07 Apr 2024 14:52:31 +0000
Message-ID: <302350.r1985112564@nixpkgs.nixlore.dev>
In-Reply-To: <302350@nixpkgs.nixlore.dev>
References: <302350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302350#pullrequestreview-1985112564
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

thank you for taking over.
Compiled fine both with and without cuda.
With cuda, I saw this
```
go: downloading github.com/russross/blackfriday/v2 v2.1.0
buildPhase completed in 1 minutes 27 seconds
Running phase: checkPhase
/nix/store/p7x1k3vjfljjzc2j5gnv86ibmlnk17gs-stdenv-linux/setup: line 1582: getGoDirs: command not found
Running phase: installPhase
Running phase: fixupPhase
```
that is probably unrelated to the PR but I thought I would mention it anyway.

Reviewed-by: teto <teto@users.noreply.github.com>

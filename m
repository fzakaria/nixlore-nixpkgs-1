From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fluxus, racket_7_9: drop
Date: Fri, 06 Dec 2024 07:44:27 +0000
Message-ID: <362330.r2483882357@nixpkgs.nixlore.dev>
In-Reply-To: <362330@nixpkgs.nixlore.dev>
References: <362330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362330#pullrequestreview-2483882357
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

~~Please add entries to `pkgs/top-level/aliases.nix` in the form:~~
```nix
~~packagename = throw "packagename was removed due to being unmaintained/insecure/etc. List replacements here.";~~
```

(Ignore me, I should learn how to read.)

Additionally, please add an entry to the changelog at `nixos/doc/manual/release-notes/rl-2505.section.md`.

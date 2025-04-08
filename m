From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update beeper 4.0.623 and add zh4ngx as maintainer
Date: Tue, 08 Apr 2025 22:31:12 +0000
Message-ID: <395624.c2787796817@nixpkgs.nixlore.dev>
In-Reply-To: <395624@nixpkgs.nixlore.dev>
References: <395624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395624#issuecomment-2787796817
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zh4ngx if you run this at the root of the repo in your working branch it should automatically fetch the new version and update the hash for you.

```
nix-shell maintainers/scripts/update.nix --argstr package beeper

```

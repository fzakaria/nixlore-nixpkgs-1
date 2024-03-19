From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: fix darwin signing failure
Date: Tue, 19 Mar 2024 20:59:50 +0000
Message-ID: <297089.r1947384302@nixpkgs.nixlore.dev>
In-Reply-To: <297089@nixpkgs.nixlore.dev>
References: <297089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297089#pullrequestreview-1947384302
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Well, I can't really speak for the macOS part of this fix, since as you could presume, I don't own any mac at all. But at least the apps is still running and building fine on good old fashion x86 Linux 🙃. Meanwhile, the nix code looks good to me, even if I would highly appreciate if @alyssais could also give her points of view on the whole PR and whether this PR fixed @MoritzR issue.

Result of `nixpkgs-review pr 297089` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- drawio
- drawio-headless
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist

Reviewed-by: DarkOnion0 <DarkOnion0@users.noreply.github.com>

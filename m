From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: 1.9.0 -> 1.10.0
Date: Mon, 19 Feb 2024 01:32:52 +0000
Message-ID: <287947.r1887409728@nixpkgs.nixlore.dev>
In-Reply-To: <287947@nixpkgs.nixlore.dev>
References: <287947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287947#pullrequestreview-1887409728
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package builds on x86_64-linux
- [X] executables tested on x86_64-linux using ibus and emacs-rime

##### Possible improvements

When reviewing [new commits][1], I [find][2] that `librime` still uses three vendored dependencies, which is not satisfying.  I created https://github.com/NixOS/nixpkgs/issues/289883 for that.

##### Comments

[1]: https://github.com/rime/librime/compare/1.9.0...1.10.0
[2]: https://github.com/rime/librime/commit/4c5db399b10d8558e6a954a5bca1ddfa1a645e17

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>

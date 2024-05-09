From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Babeltrace updates and Python modules
Date: Thu, 09 May 2024 15:30:48 +0000
Message-ID: <285681.c2102893033@nixpkgs.nixlore.dev>
In-Reply-To: <285681@nixpkgs.nixlore.dev>
References: <285681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285681#issuecomment-2102893033
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed build failures with Python 3.12. The needed changes are in [my branch](https://github.com/NixOS/nixpkgs/compare/master...wentasah:nixpkgs:package/python-babeltrace), which is rebased to `nixos-unstable`. @hacker1024 feel free to cherry pick the last three patches and put them here (or let me know and I'll submit a new PR from my branch).

It seems that the failures of `ceph` and `qemu` are not caused by this PR. I may have time to investigate the other failures reported by nixpkgs-review later.

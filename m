From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {liboop,lsh}: drop
Date: Wed, 14 Aug 2024 00:25:08 +0000
Message-ID: <334495.c2287488807@nixpkgs.nixlore.dev>
In-Reply-To: <334495@nixpkgs.nixlore.dev>
References: <334495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334495#issuecomment-2287488807
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an unmaintained package (both upstream and downstream) that is only used for an SSH client that also has no listed maintainers, hasn’t seen an upstream release in over a decade, and yet is still stuck on a version from 2007 in Nixpkgs. We should remove them both.

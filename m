From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammar: ensure enough space when updating id of shared lib on Darwin
Date: Mon, 04 Dec 2023 05:36:58 +0000
Message-ID: <271974.r1761628101@nixpkgs.nixlore.dev>
In-Reply-To: <271974@nixpkgs.nixlore.dev>
References: <271974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271974#pullrequestreview-1761628101
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change looks good -- one nit described inline.
a couple of things:
1. how do i build this on darwin to reproduce this error?
2. i started to run a `nix run .\#nixpkgs-review -- pr 271974`  from the nixpkgs src root and it seems like this causes 1.4k rebuilds, so the change might need to target the staging branch -- i've never done this but there are some pointers in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging)

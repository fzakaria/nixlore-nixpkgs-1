From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.escapeRegex: fix with `boost::regex` implementation
Date: Fri, 01 Dec 2023 00:02:11 +0000
Message-ID: <271245.c1834946640@nixpkgs.nixlore.dev>
In-Reply-To: <271245@nixpkgs.nixlore.dev>
References: <271245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271245#issuecomment-1834946640
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@9999years The problem is that _Nix_ broke backwards compatibility. Older versions of Nixpkgs should always work with newer Nix versions.

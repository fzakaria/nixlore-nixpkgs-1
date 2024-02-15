From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerbolyze: init at v3.1.7, gerbonara: init at v1.2.0
Date: Thu, 15 Feb 2024 00:23:21 +0000
Message-ID: <286368.r1881531893@nixpkgs.nixlore.dev>
In-Reply-To: <286368@nixpkgs.nixlore.dev>
References: <286368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286368#pullrequestreview-1881531893
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 286368` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- gerbolyze
- gerbolyze.dist
- python311Packages.gerbonara
- python311Packages.gerbonara.dist

LGTM for the most part, just some nits.

Would it make sense to split of `svg-flatten` into a separate package? If so consider moving its definition to a separate folder in `by-name` and `inherit (gerbolyze) version src;`

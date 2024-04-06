From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: re-add meta.repository (resurrected)
Date: Sat, 06 Apr 2024 11:57:15 +0000
Message-ID: <301947.r1984488488@nixpkgs.nixlore.dev>
In-Reply-To: <301947@nixpkgs.nixlore.dev>
References: <301947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301947#pullrequestreview-1984488488
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As with its predecessor, I think the design of this (not any particular line of code in this PR, but the dependency of `meta` on `src`) needs to be discussed more before this PR is merged. I'll withdraw my objection if it is discussed and I'm outvoted or convinced otherwise, but there's no need for haste here. We should take the time to hash it out in #293838.

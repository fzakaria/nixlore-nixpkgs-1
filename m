From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgdb: fix compilation with GCC14
Date: Mon, 30 Dec 2024 14:16:57 +0000
Message-ID: <369323.c2565540588@nixpkgs.nixlore.dev>
In-Reply-To: <369323@nixpkgs.nixlore.dev>
References: <369323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369323#issuecomment-2565540588
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paparodeo Sorry, the reponse of @pks-t sounded reasonable to me and at least the fixes the build. We have lots of these small gcc14 fixes and IMHO it doesn't make sense to waste time on searching for the perfect solution (i.e. upstream patch) for every package.

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop uses of `libsoup_2_4` where possible
Date: Sun, 20 Apr 2025 10:51:08 +0000
Message-ID: <398783.c2817112529@nixpkgs.nixlore.dev>
In-Reply-To: <398783@nixpkgs.nixlore.dev>
References: <398783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398783#issuecomment-2817112529
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, i just checked.
`cinny-desktop` does still work.
**ALL** of the libsoup collisions here were present *before* this change. We really should be good.

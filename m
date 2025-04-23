From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop uses of `libsoup_2_4` where possible
Date: Wed, 23 Apr 2025 08:46:33 +0000
Message-ID: <398783.c2823529358@nixpkgs.nixlore.dev>
In-Reply-To: <398783@nixpkgs.nixlore.dev>
References: <398783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398783#issuecomment-2823529358
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this is 108 deps on old libsoup, almost all (except dleyna) going through webkitgtk_4_0
Webkitgtk_4_0 has a transient dep on libsoup_3 via geoclue2, which is kind of silly, so all of those are inherently conflicting libsoups and always were.

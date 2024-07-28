From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Treewide: remove inactive maintainer viric
Date: Sun, 28 Jul 2024 14:56:27 +0000
Message-ID: <330232.c2254546850@nixpkgs.nixlore.dev>
In-Reply-To: <330232@nixpkgs.nixlore.dev>
References: <330232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330232#issuecomment-2254546850
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think overall having detection for unused with statements is quite useful, while having an exception just for `maintainer` fields would make it only more complex.

From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses: refactor internal mkLicense to avoid future typo bugs
Date: Mon, 08 Jul 2024 05:39:17 +0000
Message-ID: <325384.c2213071100@nixpkgs.nixlore.dev>
In-Reply-To: <325384@nixpkgs.nixlore.dev>
References: <325384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325384#issuecomment-2213071100
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The // stuff in that CUDA package made me assume that there was no real way to get reliable checking, but I guess even that could be covered by the meta type‐checking stuff?

Indeed that would catch ad-hoc attrset additions too.

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update to webkitgtk_4_1 where possible
Date: Thu, 17 Apr 2025 18:04:29 +0000
Message-ID: <398999.c2813687912@nixpkgs.nixlore.dev>
In-Reply-To: <398999@nixpkgs.nixlore.dev>
References: <398999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398999#issuecomment-2813687912
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just fixed two oversights (`webkitgtk` propagates correct libsoup, so unless explicitly depended upon it shouldn't be listed here). I also added the testing methodology used to the commit message.

To the best of my knowledge and ability, nothing should break from this, though if it does it can easily be reverted later.

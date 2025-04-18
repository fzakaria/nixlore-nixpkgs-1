From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eztrace: 1.1-11 -> 2.1.1, fix build, adopt, otf2: fix cross
Date: Fri, 18 Apr 2025 15:20:28 +0000
Message-ID: <388855.c2815633812@nixpkgs.nixlore.dev>
In-Reply-To: <388855@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855#issuecomment-2815633812
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, it seems libotf got packaged at some point after I submitted this patch. I will drop it then and cherry-pick some cross fixes I came up with here to otf2 derivation.

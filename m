From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.composeExtensions: unify the api to use overlays
Date: Fri, 09 Aug 2024 11:58:33 +0000
Message-ID: <333389.c2277784036@nixpkgs.nixlore.dev>
In-Reply-To: <333389@nixpkgs.nixlore.dev>
References: <333389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333389#issuecomment-2277784036
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @roberth This is what i proposed in #325479.
If we have to maintain duplicate documentation, this is because we have two api functions that do the same thing basically. (or one is a strict superset of the other)

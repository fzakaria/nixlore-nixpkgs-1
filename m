From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "Fix Xf86videointel driver immediate crash on NixOS (Mesa Patch Backport)"
Date: Sun, 02 Mar 2025 10:00:01 +0000
Message-ID: <385760.c2692654089@nixpkgs.nixlore.dev>
In-Reply-To: <385760@nixpkgs.nixlore.dev>
References: <385760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385760#issuecomment-2692654089
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All right, then. @tjkeller-xyz, can you make a new PR that targets staging-24.11 instead?
Once Mesa has been updated in master, you can make another one that simply reverts the error message in xorg.xf86videointel (plus the docs changes).

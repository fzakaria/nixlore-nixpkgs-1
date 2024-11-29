From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zvbi: propagate libiconv and libintl
Date: Fri, 29 Nov 2024 05:46:06 +0000
Message-ID: <359999.r2469132707@nixpkgs.nixlore.dev>
In-Reply-To: <359999@nixpkgs.nixlore.dev>
References: <359999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359999#pullrequestreview-2469132707
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Both `libiconv` and `libintl` are platform specialized in `all-packages.nix`, so this checks out.

Reviewed-by: tobim <tobim@users.noreply.github.com>

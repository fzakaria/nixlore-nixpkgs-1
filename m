From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] Reanimate pandoc on i686
Date: Thu, 01 May 2025 06:50:59 +0000
Message-ID: <403111.r2809249575@nixpkgs.nixlore.dev>
In-Reply-To: <403111@nixpkgs.nixlore.dev>
References: <403111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403111#pullrequestreview-2809249575
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This does make wine build!
The other 32 bit things that come to mind are independent:
- steam
- mangohud
- dosbox

With wine fixed, the 32 bit packages in use on a 64 bit system should be working.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>

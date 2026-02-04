From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Wed, 04 Feb 2026 05:26:22 +0000
Message-ID: <267311.c3845431204@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#issuecomment-3845431204
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt5 will probably be around for a while longer still, so I think this may be worth doing. Splitting the PR is generally a good call when possible. Also, Qt6 can already kinda sorta cross compile, so it's significantly less bad (but still bad, because cmake).

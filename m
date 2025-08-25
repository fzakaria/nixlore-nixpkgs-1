From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bitsandbytes: do not require cuda for non cuda build
Date: Mon, 25 Aug 2025 03:37:29 +0000
Message-ID: <424174.c3218721881@nixpkgs.nixlore.dev>
In-Reply-To: <424174@nixpkgs.nixlore.dev>
References: <424174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424174#issuecomment-3218721881
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bitsandbytes has ROCm support upstream so there'll need to be a third set of attrs to merge in and it may get a bit repetitive using this structure.

From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv2: fix clang builds
Date: Sat, 20 Jul 2024 20:07:17 +0000
Message-ID: <328702.c2241280848@nixpkgs.nixlore.dev>
In-Reply-To: <328702@nixpkgs.nixlore.dev>
References: <328702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328702#issuecomment-2241280848
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy I would keep this alive until OpenCV officially deprecates it - it shouldn't receive updates or major changes, so the effort required in maintaining this should be minimal (hopefully!).

If more effort is required in the future, then we should remove it.

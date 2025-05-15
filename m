From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.19.7 -> 1.19.8, adopt orphan, CVE-2025-29482
Date: Thu, 15 May 2025 09:07:47 +0000
Message-ID: <405259.c2883110470@nixpkgs.nixlore.dev>
In-Reply-To: <405259@nixpkgs.nixlore.dev>
References: <405259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405259#issuecomment-2883110470
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2025-29482 should have been affected to libde265 instead. libde265 >= 1.0.5 is not impacted.

https://github.com/strukturag/libde265/issues/472
https://github.com/strukturag/libheif/issues/1513

For 24.11, we still need a solution for CVE-2025-43966 and CVE-2025-43967 but backporting the whole 1.19.x branch is likely to be a bit too disruptive for what seems to be relatively low risk issues.

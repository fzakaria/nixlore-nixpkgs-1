From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: remove 3.11 version, not needed any more
Date: Fri, 06 Dec 2024 13:46:59 +0000
Message-ID: <360240.c2523291779@nixpkgs.nixlore.dev>
In-Reply-To: <360240@nixpkgs.nixlore.dev>
References: <360240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360240#issuecomment-2523291779
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Historically I’ve occasionally had to split off old ones when some other package in nixpkgs couldn’t stay up to date but we didn’t want to hold back the main geos releases — if you can confirm that uses of 3.11 have all been eliminated as dependencies elsewhere, we can certainly remove!

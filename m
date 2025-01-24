From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycapnp: 1.1.0 -> 2.0.0
Date: Fri, 24 Jan 2025 10:02:28 +0000
Message-ID: <375310.c2612126576@nixpkgs.nixlore.dev>
In-Reply-To: <375310@nixpkgs.nixlore.dev>
References: <375310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375310#issuecomment-2612126576
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/capnproto/pycapnp/blob/master/CHANGELOG.md from 1.1.1 all the way to 2.0.0

Upon further research, this patch is also relevant for security because pinning the `capnproto` dependency to old enough versions might reintroduce the vulnerabilities CVE-2022-46149 and CVE-2023-48230

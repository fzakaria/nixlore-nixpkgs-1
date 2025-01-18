From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mollysocket: 1.5.5 -> 1.6.0
Date: Sat, 18 Jan 2025 19:53:58 +0000
Message-ID: <374417.c2599857268@nixpkgs.nixlore.dev>
In-Reply-To: <374417@nixpkgs.nixlore.dev>
References: <374417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374417#issuecomment-2599857268
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i should've seen this coming since mollysocket is on 1.5.2 in 24.11
backport is required because signal removed the old authentication system making mollysocket <1.6.0 defunct

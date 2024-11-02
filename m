From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-audit: 0.20.1 -> 0.21.0
Date: Sat, 02 Nov 2024 21:40:23 +0000
Message-ID: <352474.c2453168946@nixpkgs.nixlore.dev>
In-Reply-To: <352474@nixpkgs.nixlore.dev>
References: <352474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352474#issuecomment-2453168946
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danjl1100, you cannot run passthru tests because there are none defined in the package. 
You can however try some manual testing.

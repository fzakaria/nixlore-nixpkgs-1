From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp3: 3.9.0 -> 3.10.3
Date: Wed, 01 Jan 2025 01:06:04 +0000
Message-ID: <369808.c2566784121@nixpkgs.nixlore.dev>
In-Reply-To: <369808@nixpkgs.nixlore.dev>
References: <369808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369808#issuecomment-2566784121
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review https://github.com/lucasew/nixcfg/actions/runs/12565659821

I'd also run nixosTests.xrdp to test it as it uses freerdp as the client to test but the test uses `pkgs.freerdp` instead of `pkgs.freerdp3` so it would not test this code.

From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cross: replace x86_64-darwin with aarch64-darwin
Date: Tue, 03 Dec 2024 19:00:51 +0000
Message-ID: <361521.c2515356708@nixpkgs.nixlore.dev>
In-Reply-To: <361521@nixpkgs.nixlore.dev>
References: <361521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361521#issuecomment-2515356708
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the main question here is whether the aarch64-darwin builders are numerous enough to support this without slowing down native builds too much (relative to x86_64-darwin).

From Matrix:
> Winter: x86_64-darwin = aarch64-darwin with Rosetta for the sake of our infra

So this would actually put some load off of darwin builders, which is a nice side benefit.

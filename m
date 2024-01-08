From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `lib.callPackageWith`: Use abort again instead of throw and fix evaluation errors caused by it
Date: Mon, 08 Jan 2024 21:16:45 +0000
Message-ID: <278777.c1881834540@nixpkgs.nixlore.dev>
In-Reply-To: <278777@nixpkgs.nixlore.dev>
References: <278777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278777#issuecomment-1881834540
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tracked down the root problem to https://github.com/NixOS/nixpkgs/pull/276800.

Fixed with https://github.com/NixOS/nixpkgs/pull/279684

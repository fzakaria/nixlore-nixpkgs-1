From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harmonia: 0.7.5 -> 0.8.0, migrate to by-name
Date: Thu, 16 May 2024 20:22:03 +0000
Message-ID: <311634.c2116112341@nixpkgs.nixlore.dev>
In-Reply-To: <311634@nixpkgs.nixlore.dev>
References: <311634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311634#issuecomment-2116112341
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, is there a reason why we're not pulling the NixOS tests from harmonia upstream?

This would be import from derivation, which we cannot do in nixpkgs.

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Mon, 25 Nov 2024 19:01:50 +0000
Message-ID: <354451.c2498811726@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2498811726
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think that sounds reasonable. The `stdenv` workaround is sort of weird and broken in the way that things were before we added that code in the first place, but it shouldn’t make things actively worse and it seems an acceptable compromise for testing CA derivations. As far as a tracking issue goes, are there more PRs than https://github.com/NixOS/nixpkgs/pull/350137 and https://github.com/NixOS/nixpkgs/pull/297466 that would need undoing?

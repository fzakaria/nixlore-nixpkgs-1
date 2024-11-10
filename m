From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Sun, 10 Nov 2024 04:03:46 +0000
Message-ID: <350736.c2466574465@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#issuecomment-2466574465
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I’d like to get our OpenJDK and OpenJFX packages building on Darwin so that we can use a source‐built JDK on all platforms and probably drop Zulu as redundant.

I already did the update in https://github.com/NixOS/nixpkgs/pull/351025, which might be it. It’s possible there’s something else going on too, though, since r-ryantm can be a bit finnicky. If we don’t get the next batch of updates automatically I’ll look into it.

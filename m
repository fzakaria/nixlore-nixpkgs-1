From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.limine.bios: init
Date: Fri, 23 May 2025 16:54:51 +0000
Message-ID: <391368.c2905116224@nixpkgs.nixlore.dev>
In-Reply-To: <391368@nixpkgs.nixlore.dev>
References: <391368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391368#issuecomment-2905116224
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures on Darwin is expected. And GHA aarch64 runner doesn't support building NixOS tests. 

Secureboot test failure is also expected on GHA (I have no idea why).

Since, @lzcunt seems to be busy, I will adopt this PR, push the changes myself and try to get this going. I hope that's fine with you.

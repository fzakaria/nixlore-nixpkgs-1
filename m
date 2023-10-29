From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetube: fix build, use latest electron
Date: Sun, 29 Oct 2023 19:41:20 +0000
Message-ID: <264084.c1784206743@nixpkgs.nixlore.dev>
In-Reply-To: <264084@nixpkgs.nixlore.dev>
References: <264084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264084#issuecomment-1784206743
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My idea was that every time a new freetube version comes out, we check which electron version was packaged with it and change the pin in nixpkgs accordingly. I agree that _27 being marked as insecure/etc could be a problem though - it's a tradeoff, and a rather uncertain one, because we don't know what further breakages might be introduced with future versions. So yeah, let's remove the pin for now and add it in again in case an electron version mismatch is causing problems in the future.

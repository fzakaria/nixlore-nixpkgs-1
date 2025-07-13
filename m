From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: documentation on aapt via `GRADLE_OPTS` is wrong/does not work
Date: Sun, 13 Jul 2025 20:40:39 +0000
Message-ID: <402297.c3067290117@nixpkgs.nixlore.dev>
In-Reply-To: <402297@nixpkgs.nixlore.dev>
References: <402297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402297#issuecomment-3067290117
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that `GRADLE_OPTS` as documented in the manual does *not* have any effect, even with cleared cache and a fresh daemon.

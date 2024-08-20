From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2024.6.4 -> 2024.8.0
Date: Tue, 20 Aug 2024 09:34:20 +0000
Message-ID: <330137.c2298413424@nixpkgs.nixlore.dev>
In-Reply-To: <330137@nixpkgs.nixlore.dev>
References: <330137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330137#issuecomment-2298413424
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 This is *not* ready for review. The app still fails to launch.

> I can't really test this right now since electron_31 is not cached yet.

You can replace `electron_31` with `electron_31-bin` for testing.

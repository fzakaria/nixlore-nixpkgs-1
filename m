From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.41.1 -> 0.44.0, phoc: 0.41.0 -> 0.44.0, squeekboard: 1.41.0 -> 1.43.1
Date: Sun, 29 Dec 2024 00:32:24 +0000
Message-ID: <347307.c2564568994@nixpkgs.nixlore.dev>
In-Reply-To: <347307@nixpkgs.nixlore.dev>
References: <347307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347307#issuecomment-2564568994
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

phosh is now completely broken since 9673dfc9770257cc8b48fed660fda689fd7c1bd2 (first noticed on my PinePhone). This can also be seen in the NixOS test. I should probably bisect seatd now.

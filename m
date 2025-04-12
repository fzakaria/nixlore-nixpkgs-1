From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-cosmic: substitute fallback background path
Date: Sat, 12 Apr 2025 15:57:06 +0000
Message-ID: <397972.c2798885371@nixpkgs.nixlore.dev>
In-Reply-To: <397972@nixpkgs.nixlore.dev>
References: <397972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397972#issuecomment-2798885371
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are broken on `aarch64-linux` altogether. It works on aarch64 bare metal, tested on Rock 5B (bare metal) and M4 (virtualized via UTM) so I didn't restrict them to `x86_64-linux`.

In hindsight, I should've mentioned that it worked on bare metal and inside UTM in the PR adding tests, sorry about that.

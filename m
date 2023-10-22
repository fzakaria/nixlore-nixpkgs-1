From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.5.2 -> 6.5.3
Date: Sun, 22 Oct 2023 20:24:04 +0000
Message-ID: <262737.c1774190307@nixpkgs.nixlore.dev>
In-Reply-To: <262737@nixpkgs.nixlore.dev>
References: <262737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262737#issuecomment-1774190307
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the issue with udiskie is keytools being built with Python 3.11 instead of 3.10 as it was a week ago when Hydra passed, so unrelated.

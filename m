From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/user-groups: add a toggle for user account creation
Date: Tue, 26 Nov 2024 13:33:09 +0000
Message-ID: <358646.c2500816376@nixpkgs.nixlore.dev>
In-Reply-To: <358646@nixpkgs.nixlore.dev>
References: <358646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358646#issuecomment-2500816376
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a basic check to verify user with `id`. Grepping `/etc/passwd` would also work, but this is shorter :)

Checks if the user exists, and if it can log in. Should be sufficient for most cases, but I think we can also verify if `enable = false` works as intended.

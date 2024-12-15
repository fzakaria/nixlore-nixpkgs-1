From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eddie: init at 2.24.4
Date: Sun, 15 Dec 2024 18:34:41 +0000
Message-ID: <332532.c2543993850@nixpkgs.nixlore.dev>
In-Reply-To: <332532@nixpkgs.nixlore.dev>
References: <332532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332532#issuecomment-2543993850
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having to add dot net runtime 6 to the EOL list in order to install this. Is this due to eddie?

The only difference in getting this error or not is from `eddie`. I've tried it with my flake.nix as well as nix-shell.

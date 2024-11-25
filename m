From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: fix compatibility with zlib-ng
Date: Mon, 25 Nov 2024 16:29:21 +0000
Message-ID: <358812.c2498489165@nixpkgs.nixlore.dev>
In-Reply-To: <358812@nixpkgs.nixlore.dev>
References: <358812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358812#issuecomment-2498489165
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint! I think I'll just reverse the pname check because the only incompatible variant is actually `openresty`.

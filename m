From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: toppler
Date: Wed, 15 May 2024 12:58:22 +0000
Message-ID: <311017.c2112452119@nixpkgs.nixlore.dev>
In-Reply-To: <311017@nixpkgs.nixlore.dev>
References: <311017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311017#issuecomment-2112452119
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm bisecting but it's going to take a while. While the game itself is small, it has a very large build closure due to povray and gimp

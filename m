From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDL2_ttf failing to compile C
Date: Sun, 17 Mar 2024 17:51:17 +0000
Message-ID: <296692.c2002553685@nixpkgs.nixlore.dev>
In-Reply-To: <296692@nixpkgs.nixlore.dev>
References: <296692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296692#issuecomment-2002553685
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You use `gcc` in the makefile while only `clangStdenv` is provided.

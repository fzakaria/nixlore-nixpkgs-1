From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.dvisvgm: 3.0.3 -> 3.1.2
Date: Sun, 10 Mar 2024 23:53:33 +0000
Message-ID: <294817.c1987417602@nixpkgs.nixlore.dev>
In-Reply-To: <294817@nixpkgs.nixlore.dev>
References: <294817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294817#issuecomment-1987417602
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I saw for https://github.com/NixOS/nixpkgs/pull/293894#issuecomment-1984388119 was that it's caused by issue with GS detection in autotools (it failed to compile with implicitly defined `exit` function).

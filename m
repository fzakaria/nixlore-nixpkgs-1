From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: toppler
Date: Fri, 17 May 2024 06:02:34 +0000
Message-ID: <311017.c2116778717@nixpkgs.nixlore.dev>
In-Reply-To: <311017@nixpkgs.nixlore.dev>
References: <311017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311017#issuecomment-2116778717
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

59048500b27505ef81b13bc0716a2822be616b4e is the first bad commit. seems like povray behaves differently when compiled with gcc 13

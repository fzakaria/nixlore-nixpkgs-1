From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockpit: fix listen port (#371245)
Date: Sat, 18 Jan 2025 14:54:37 +0000
Message-ID: <374667.c2599749589@nixpkgs.nixlore.dev>
In-Reply-To: <374667@nixpkgs.nixlore.dev>
References: <374667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374667#issuecomment-2599749589
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elratt0r did it right.

Cockpit wasnt respecting the port option, now it is, and the problem with the other approach is that it listened on both 9090 and the selected port, which you solved and setup the test to check it. 

I think this is ready for merge.

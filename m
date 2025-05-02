From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mounting /run/etc-metadata fails with overlay based `/etc`
Date: Fri, 02 May 2025 10:10:52 +0000
Message-ID: <340511.c2846857487@nixpkgs.nixlore.dev>
In-Reply-To: <340511@nixpkgs.nixlore.dev>
References: <340511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340511#issuecomment-2846857487
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once we have `util-linux` >= 2.41 in nixpkgs, we could switch to using file-backed mounts for erofs, that would probably solve the issue (even though I don't understand what triggers it in detail)

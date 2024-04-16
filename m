From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 6.05.01 -> 6.7
Date: Tue, 16 Apr 2024 22:53:45 +0000
Message-ID: <300797.c2060039025@nixpkgs.nixlore.dev>
In-Reply-To: <300797@nixpkgs.nixlore.dev>
References: <300797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300797#issuecomment-2060039025
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Don't know if `man` allows for file names to differ from entries it contains.
> 
> I'm not sure if I understand what you say. Can you reword?

Does `man 2 _Exit` always have to imply `_Exit.2` file name? Or is there a way to encode an indirection that would allow having a different file name?

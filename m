From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: fix build with musl libc
Date: Fri, 12 Jan 2024 19:26:59 +0000
Message-ID: <263147.c1889835887@nixpkgs.nixlore.dev>
In-Reply-To: <263147@nixpkgs.nixlore.dev>
References: <263147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263147#issuecomment-1889835887
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please instead patch out the werror [github.com/search?q=repo%3Anginx%2Fnginx%20werror&type=code](https://github.com/search?q=repo%3Anginx%2Fnginx%20werror&type=code)
> 
> I think then we can remove most of CFLAGS_COMPILE

NACK, I think we ought to keep the `-Werror`.

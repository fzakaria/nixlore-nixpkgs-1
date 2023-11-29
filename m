From: "bee1850" <bee1850@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin4 service fails to start in and out of declarative container
Date: Wed, 29 Nov 2023 09:54:39 +0000
Message-ID: <270624.c1831568258@nixpkgs.nixlore.dev>
In-Reply-To: <270624@nixpkgs.nixlore.dev>
References: <270624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270624#issuecomment-1831568258
X-GitHub-Login: bee1850
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I was able to reproduce the error. Unfortunately, you clipped the important part. If you'd look at the output of `journalctl -xeu pgadmin.service` you'd notice a line: `Password must be at lest 6 characters. Please try again`
> 
> I admit the line is buried in python errors and tracebacks. So please try again with a password.
> 
> For reference: There is a nixosTest for pgadmin. If all else fails, try to use those settings and see of these work ;-)

Oh, i just noticed! Weird, i swear i've used this password before and it worked (locally only of course, for studying only).

I'll try to update it now!
Thank you :)

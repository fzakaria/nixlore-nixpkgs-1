From: "abbec" <abbec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clippy not working for cross targets
Date: Mon, 08 Jan 2024 10:11:33 +0000
Message-ID: <278508.c1880707973@nixpkgs.nixlore.dev>
In-Reply-To: <278508@nixpkgs.nixlore.dev>
References: <278508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278508#issuecomment-1880707973
X-GitHub-Login: abbec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> > Note the path used in LD_LIBRARY_PATH which is also in the output from clippy-driver --print=sysroot:
> 
> do not be fooled by the name. With the cross compilation optimization rustc the $target- prefix can not be relied upon. You'd have to actually check the contents of that store path to be sure it does not contain the cross std library.

It does not though.

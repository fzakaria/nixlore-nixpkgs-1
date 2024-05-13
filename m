From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.rsyncd.port` doesn't change the port
Date: Mon, 13 May 2024 08:41:41 +0000
Message-ID: <304293.c2106986526@nixpkgs.nixlore.dev>
In-Reply-To: <304293@nixpkgs.nixlore.dev>
References: <304293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304293#issuecomment-2106986526
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a quote from an older manpage, the one I have says:
```
GLOBAL PARAMETERS
       The first parameters in the file (before a  [module]  header)  are  the
       global  parameters.  Rsync also allows for the use of a "[global]" mod‐
       ule name to indicate the start of one or more global-parameter sections
       (the name must be lower case).

...

VERSION
       This manpage is current for version 3.2.7 of rsync.
```

We can't rule out the possibility that this is a bug in rsync.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paperless thinks that consumption dir doesn't exist
Date: Thu, 27 Feb 2025 22:11:04 +0000
Message-ID: <369663.c2689221540@nixpkgs.nixlore.dev>
In-Reply-To: <369663@nixpkgs.nixlore.dev>
References: <369663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369663#issuecomment-2689221540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you share the result of running `namei -l /mnt/data/share`?
> 
> ```
> ❯ namei -l /mnt/data/share
> f: /mnt/data/share
> drwxr-xr-x root root  /
> drwxr-xr-x root root  mnt
> drwxrwxrwx root root  data
> drwxrwx--- root users share
> ```

That has the wrong permissions. It should be paperless:paperless (IIRC)

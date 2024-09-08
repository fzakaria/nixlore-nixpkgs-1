From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.7.2 -> 2.8.0
Date: Sun, 08 Sep 2024 09:29:14 +0000
Message-ID: <340015.c2336615141@nixpkgs.nixlore.dev>
In-Reply-To: <340015@nixpkgs.nixlore.dev>
References: <340015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340015#issuecomment-2336615141
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> grass is broken on darwin on master:
> 
> ```shell
> grass> patching file db/drivers/mysql/db.c
> grass> Hunk #1 FAILED at 52.
> grass> 1 out of 1 hunk FAILED -- saving rejects to file db/drivers/mysql/db.c.rej
> ```

Thanks, issue created https://github.com/NixOS/nixpkgs/issues/340475

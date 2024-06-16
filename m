From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Sun, 16 Jun 2024 06:19:33 +0000
Message-ID: <310617.c2171081690@nixpkgs.nixlore.dev>
In-Reply-To: <310617@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#issuecomment-2171081690
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It fails when cross-compiling Python itself:
> 
> ```
> python3> In file included from ./Include/internal/pycore_object.h:13,
> python3>                  from Objects/cellobject.c:4:
> python3> ./Include/internal/pycore_interp.h:193:24: error: field 'dtoa' has incomplete type
> python3>   193 |     struct _dtoa_state dtoa;
> python3>       |                        ^~~~
> ```

Could you share in a gist the full build log please?

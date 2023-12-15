From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-run: init at 0.0.2
Date: Fri, 15 Dec 2023 00:45:00 +0000
Message-ID: <273453.c1857092645@nixpkgs.nixlore.dev>
In-Reply-To: <273453@nixpkgs.nixlore.dev>
References: <273453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273453#issuecomment-1857092645
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems the entrypoints need wrapping to properly enter the python environment
>
> ```
> $ results/xwayland-run/bin/xwfb-run
> Traceback (most recent call last):
>   File "/dev/shm/nixpkgs-review/pr-273453/results/xwayland-run/bin/xwfb-run", line 30, in <module>
>     from wlheadless.wlheadless_common import WlheadlessCommon
> ModuleNotFoundError: No module named 'wlheadless'
> ```
>
> Consider `buildPythonApplication` with `pyproject=false` instead of `stdenv.mkDerivation`

Sorry! Done.

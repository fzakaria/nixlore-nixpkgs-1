From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 21 Jan 2024 00:31:50 +0000
Message-ID: <275701.c1902462436@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1902462436
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cwp maybe we can do pypy later and ship this first?

If it were just `mypy` (sic), sure, but I think it breaks all the shell wrappers that `buildPythonPackage` creates. I'm still studying how they work. Maybe we can come up with something that doesn't rely on the sitecustomize.py hook.

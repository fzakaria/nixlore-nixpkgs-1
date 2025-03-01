From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsm: stop propagating wrapped tools
Date: Sat, 01 Mar 2025 16:56:21 +0000
Message-ID: <385933.c2692317734@nixpkgs.nixlore.dev>
In-Reply-To: <385933@nixpkgs.nixlore.dev>
References: <385933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385933#issuecomment-2692317734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another concern I might add is: wrapping with Python (required) leaks it to the environment of the running WM as well, which I would love a solution for, to prevent it.

Through PYTHONPATH or the python binary in PATH? That could probably be fixed by unsetting the env or manual wrapping.

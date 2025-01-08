From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Wed, 08 Jan 2025 10:44:23 +0000
Message-ID: <345554.c2577359442@nixpkgs.nixlore.dev>
In-Reply-To: <345554@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#issuecomment-2577359442
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems unblob is not compatible with current library versions
>
> ```
> Checking runtime dependencies for unblob-24.12.4-py3-none-any.whl
>   - cryptography<44.0,>=41.0 not satisfied by version 44.0.0
>   - lief<0.16.0,>=0.15.1 not satisfied by version 0.16.1
> ```
>
> You may need to add these to `pythonRelaxDeps` (check afterwards that the program still works).

Lief needs code changes as well. These are fixed on the `main` branch as well. Will release a new version soon(tm)

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Sat, 09 Dec 2023 04:09:42 +0000
Message-ID: <271586.c1848218915@nixpkgs.nixlore.dev>
In-Reply-To: <271586@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#issuecomment-1848218915
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a rebase to resolve all the conflicts introduced by the PR that set explicit format on master. Also, Python 3.12.1 arrived in the meantime. Tried to move most conflicting packages to PEP517 builds, but I certainly failed here and there, we'll see.

Will trigger another eval now, but it will probably take a day until I can give feedback.

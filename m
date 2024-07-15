From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.jellyfin: 1.0.3 -> 1.0.4
Date: Mon, 15 Jul 2024 19:59:49 +0000
Message-ID: <327094.c2229279331@nixpkgs.nixlore.dev>
In-Reply-To: <327094@nixpkgs.nixlore.dev>
References: <327094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327094#issuecomment-2229279331
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixes missing distutils module.

i don't see anything related to that :thinking:

> Moved the zip fix to a patch, because the `build.py` file moved, and the sed command silently did nothing.

for future reference: https://nixos.org/manual/nixpkgs/stable/#fun-substitute-replace-fail :tada:

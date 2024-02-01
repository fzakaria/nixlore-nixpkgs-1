From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] Seafile 10
Date: Thu, 01 Feb 2024 20:45:35 +0000
Message-ID: <285305.c1922214288@nixpkgs.nixlore.dev>
In-Reply-To: <285305@nixpkgs.nixlore.dev>
References: <285305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285305#issuecomment-1922214288
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> backport tag was added before 23.11 was finalized, and and major bumps are generally not backported. Reply if you think this should still be backported

Since seafile-server is currently broken on 23.11 without this, I think this warrants a backport. Specifically, this would fix #272025.

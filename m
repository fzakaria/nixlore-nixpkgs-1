From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-symlinks-relative.sh: optimize - use multiple cores
Date: Fri, 06 Jun 2025 15:53:08 +0000
Message-ID: <411981.c2949719935@nixpkgs.nixlore.dev>
In-Reply-To: <411981@nixpkgs.nixlore.dev>
References: <411981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411981#issuecomment-2949719935
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added more tests for `parallelRun` and `parallelMap` for the scenario where the input is empty (like when `find` doesn't find anything)

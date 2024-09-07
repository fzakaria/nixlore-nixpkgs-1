From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.quantities: prevent arbitrary code eval
Date: Sat, 07 Sep 2024 22:08:00 +0000
Message-ID: <339916.c2336465182@nixpkgs.nixlore.dev>
In-Reply-To: <339916@nixpkgs.nixlore.dev>
References: <339916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339916#issuecomment-2336465182
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build python312Packages.neo
> 
> looks like it needs its deps relaxed

But many tests fail when that is relaxed.

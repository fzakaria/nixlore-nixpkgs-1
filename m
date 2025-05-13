From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.guestfs: 1.40.1 -> 1.40.2; mark broken on 3.13
Date: Tue, 13 May 2025 14:58:41 +0000
Message-ID: <406620.c2876877652@nixpkgs.nixlore.dev>
In-Reply-To: <406620@nixpkgs.nixlore.dev>
References: <406620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406620#issuecomment-2876877652
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, looks like a compilation error with Python: `error: implicit declaration of function ‘PyEval_ThreadsInitialized’`.

`broken` it is.

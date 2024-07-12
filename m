From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: update to 4.7.0, drop all the old versions
Date: Fri, 12 Jul 2024 05:45:10 +0000
Message-ID: <323822.c2224760430@nixpkgs.nixlore.dev>
In-Reply-To: <323822@nixpkgs.nixlore.dev>
References: <323822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323822#issuecomment-2224760430
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I wonder how come CI was green. A quick `git grep scons.override` reveals a few more evaluations fixes missing...

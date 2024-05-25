From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.13.1 -> 3.13.2
Date: Sat, 25 May 2024 19:42:18 +0000
Message-ID: <313794.c2131415182@nixpkgs.nixlore.dev>
In-Reply-To: <313794@nixpkgs.nixlore.dev>
References: <313794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313794#issuecomment-2131415182
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest the following patch to deal with `RUNTIME_DIRECTORY` containing multiple directories:

Note that this is assuming that `/run/akkoma` comes first in the list, and would fail if it were `/run/confinement/akkoma` which is an inaccessible path.

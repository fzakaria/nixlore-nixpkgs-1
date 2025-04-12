From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.authlib: 1.5.1 -> 1.5.2
Date: Sat, 12 Apr 2025 10:26:07 +0000
Message-ID: <395671.c2798775869@nixpkgs.nixlore.dev>
In-Reply-To: <395671@nixpkgs.nixlore.dev>
References: <395671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395671#issuecomment-2798775869
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen I tried bumping canaille to 0.0.72 to unblock this bump, but it seems to be a bit more involved.

https://github.com/NixOS/nixpkgs/issues/389861#issuecomment-2726361949 suggests we earlier already disabled some tests a month ago to get the build to pass, but I'm worried this just means canaille right now is already  broken in nixpkgs.

Do you plan to bump this package soon? Otherwise I'd propose marking it as broken for now.

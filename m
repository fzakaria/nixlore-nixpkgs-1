From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: fix build with musl libc
Date: Wed, 25 Oct 2023 08:36:33 +0000
Message-ID: <263147.r1696708109@nixpkgs.nixlore.dev>
In-Reply-To: <263147@nixpkgs.nixlore.dev>
References: <263147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263147#pullrequestreview-1696708109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please instead patch out the werror https://github.com/search?q=repo%3Anginx%2Fnginx%20werror&type=code

I think then we can remove most of CFLAGS_COMPILE

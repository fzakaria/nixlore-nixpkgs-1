From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblas: fix build with boost 1.86
Date: Tue, 31 Dec 2024 09:09:58 +0000
Message-ID: <369334.c2566267475@nixpkgs.nixlore.dev>
In-Reply-To: <369334@nixpkgs.nixlore.dev>
References: <369334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369334#issuecomment-2566267475
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the problem is related to dropped support of C++98 in boost 1.84.0.

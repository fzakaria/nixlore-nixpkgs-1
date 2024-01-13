From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OneTagger
Date: Sat, 13 Jan 2024 18:05:58 +0000
Message-ID: <278392.c1890639378@nixpkgs.nixlore.dev>
In-Reply-To: <278392@nixpkgs.nixlore.dev>
References: <278392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278392#issuecomment-1890639378
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It hasn't been packaged into a release yet, but onetagger-cli is a single binary release that only relies on glibc. It can also run in "server" mode, which doesn't need any dependencies (again, apart from glibc). Perhaps that should be a separate package request though?
See https://github.com/Marekkon5/onetagger/issues/314

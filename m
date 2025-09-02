From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db4: fix pthread configure detection
Date: Tue, 02 Sep 2025 02:10:00 +0000
Message-ID: <324471.c3243567928@nixpkgs.nixlore.dev>
In-Reply-To: <324471@nixpkgs.nixlore.dev>
References: <324471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324471#issuecomment-3243567928
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`"--with-mutex=POSIX/pthreads";` used to fix GCC-14, but this PR fixes only Clang, so GCC-14 is broken again

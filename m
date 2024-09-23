From: "LoganEvans" <LoganEvans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: fix cross-compile to Windows
Date: Mon, 23 Sep 2024 22:41:00 +0000
Message-ID: <344079.c2369667618@nixpkgs.nixlore.dev>
In-Reply-To: <344079@nixpkgs.nixlore.dev>
References: <344079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344079#issuecomment-2369667618
X-GitHub-Login: LoganEvans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericson2314 For `pkgsCross.mingw32`, it seemed natural to want to use `windows.pthreads`, but that doesn't work. Is there a major difference between `windows.mingw_x64_pthreads` and `windows.pthreads`?

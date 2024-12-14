From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.windows.mingw_w64_pthreads
Date: Sat, 14 Dec 2024 00:23:45 +0000
Message-ID: <362550.c2542583895@nixpkgs.nixlore.dev>
In-Reply-To: <362550@nixpkgs.nixlore.dev>
References: <362550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362550#issuecomment-2542583895
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching this!

Seems this was an issues with the headers using the wrong CRT, causing its dependents to fail. Should be fixed with the above

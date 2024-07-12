From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Python 3.12 packages segfault on import PyQt5
Date: Fri, 12 Jul 2024 06:30:46 +0000
Message-ID: <326333.c2224882069@nixpkgs.nixlore.dev>
In-Reply-To: <326333@nixpkgs.nixlore.dev>
References: <326333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326333#issuecomment-2224882069
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK apparently upstream and downstream experienced this issue as well:

https://www.riverbankcomputing.com/pipermail/pyqt/2023-October/045542.html

https://github.com/NixOS/nixpkgs/pull/325893

I will try to remember to close this issue once the above PR will reach branch `master`.

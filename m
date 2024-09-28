From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyinstaller: fix darwin build
Date: Sat, 28 Sep 2024 23:03:06 +0000
Message-ID: <345199.c2381018110@nixpkgs.nixlore.dev>
In-Reply-To: <345199@nixpkgs.nixlore.dev>
References: <345199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345199#issuecomment-2381018110
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing at `passthru.tests` as python is not configured for tkinter.

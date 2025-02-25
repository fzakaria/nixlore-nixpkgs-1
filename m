From: "LucianU" <LucianU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pyroma
Date: Tue, 25 Feb 2025 11:20:50 +0000
Message-ID: <303325.c2681625099@nixpkgs.nixlore.dev>
In-Reply-To: <303325@nixpkgs.nixlore.dev>
References: <303325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303325#issuecomment-2681625099
X-GitHub-Login: LucianU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be a good idea to simply not package a package with a version of Python it doesn't support (yet)? That way people can go for an older version, like in my case where I can use the package with Python 3.11 just fine.

Otherwise, if they try a broken package they might incorrectly assume that it's broken in general and not look any further.

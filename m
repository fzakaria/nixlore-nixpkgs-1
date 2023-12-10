From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fpc on x86_64-darwin
Date: Sun, 10 Dec 2023 00:42:08 +0000
Message-ID: <272960.c1848797612@nixpkgs.nixlore.dev>
In-Reply-To: <272960@nixpkgs.nixlore.dev>
References: <272960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272960#issuecomment-1848797612
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, fink fixes it by switching to /usr/bin/strip — as a non-macOS-user I have no idea which is it (and can we easily pass a comparable version)

From: "mockuser404" <mockuser404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3*Packages.pymupdf: Runtime import failure in buildEnv
Date: Mon, 05 Aug 2024 15:39:11 +0000
Message-ID: <332384.c2269369621@nixpkgs.nixlore.dev>
In-Reply-To: <332384@nixpkgs.nixlore.dev>
References: <332384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332384#issuecomment-2269369621
X-GitHub-Login: mockuser404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the patch from #332385 and it didn't fix this issue. Can someone tell me if this is a real issue or if I'm doing something wrong here. I wish to simply use pymupdf to write some python code on Nixos to extract embedded videos from pdf.

I tried with `nixpkgs.url = "github:greg-hellings/nixpkgs?ref=browsr-1.21.0";` and have the same issue.

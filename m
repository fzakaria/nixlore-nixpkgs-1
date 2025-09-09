From: "RC-14" <RC-14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.python312Packages.pygobject3
Date: Tue, 09 Sep 2025 13:22:20 +0000
Message-ID: <378447.c3270730323@nixpkgs.nixlore.dev>
In-Reply-To: <378447@nixpkgs.nixlore.dev>
References: <378447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378447#issuecomment-3270730323
X-GitHub-Login: RC-14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got that error with `python313Packages.pygobject3` because I used chaotic nyx. (at least I assume that it's that package - it only got pulled in as a dependency)
If anyone else has this issue and is using chaotic nyx, then chaotic nyx is probably the cause and you should stop using it or go to them for probable causes and fixes.

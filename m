From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostty | error while loading shared libraries: libappstream.so.5
Date: Sun, 29 Dec 2024 19:23:38 +0000
Message-ID: <368742.c2564818316@nixpkgs.nixlore.dev>
In-Reply-To: <368742@nixpkgs.nixlore.dev>
References: <368742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368742#issuecomment-2564818316
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the OS shouldn't matter, I did it on Pop!_OS on cosmic but, according to nix-tree and ldd, the ghostty bin referenced to paths on the nix store so your environment shouldn't matter. As it's using eGL you do need it to run through nixGL on Ubuntu of course, but that's a runtime issue.

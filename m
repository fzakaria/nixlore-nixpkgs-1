From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sh hx` fails
Date: Mon, 15 Apr 2024 10:39:40 +0000
Message-ID: <304186.c2056508730@nixpkgs.nixlore.dev>
In-Reply-To: <304186@nixpkgs.nixlore.dev>
References: <304186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304186#issuecomment-2056508730
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sh` is for running shell scripts not binaries. If you want to run `hx` in `kitty` the correct command would be `kitty hx`. Both `kitty` and `helix` are working as intended.

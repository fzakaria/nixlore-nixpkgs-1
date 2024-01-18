From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frogmouth: add missing `xdg` dependency
Date: Thu, 18 Jan 2024 20:51:02 +0000
Message-ID: <281861.c1899184803@nixpkgs.nixlore.dev>
In-Reply-To: <281861@nixpkgs.nixlore.dev>
References: <281861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281861#issuecomment-1899184803
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually scratch that. I only operated on the failing Hydra build and only just now saw the comment on `postUnpack`. Although this fixes the build and produces a working executable, likely the better fix would be to extend the `sed` call further to find whatever does the failing dependency check.

@figsoda sorry for the ping.

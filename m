From: "packruler" <packruler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-casts: 0.6.0 -> 0.7.0
Date: Tue, 31 Oct 2023 21:30:50 +0000
Message-ID: <263364.c1788064965@nixpkgs.nixlore.dev>
In-Reply-To: <263364@nixpkgs.nixlore.dev>
References: <263364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263364#issuecomment-1788064965
X-GitHub-Login: packruler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will need to use `electron_27` because I am getting a warning about `electron-22.3.27` being EOL when I try to install.

Update: I was able to confirm replace `electron` with `electron_27` on line 4 and `${electron}` with `${electron_27}` on line 46 fixed this issue.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: Build standard terminfo dirs into static ncurses
Date: Tue, 28 May 2024 04:57:20 +0000
Message-ID: <311411.c2134345058@nixpkgs.nixlore.dev>
In-Reply-To: <311411@nixpkgs.nixlore.dev>
References: <311411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311411#issuecomment-2134345058
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW this doesn't have to target `staging` branch, as the number of rebuilds is small because it touches only the static `ncurses`.

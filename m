From: "414owen" <414owen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix -Bprefix to not confuse lib/libc++.so and bin/c++
Date: Sun, 16 Jun 2024 09:12:30 +0000
Message-ID: <317224.c2171276177@nixpkgs.nixlore.dev>
In-Reply-To: <317224@nixpkgs.nixlore.dev>
References: <317224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317224#issuecomment-2171276177
X-GitHub-Login: 414owen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m This fixed all our haskell builds on Arm64 darwin, which were trying to link in clang++...

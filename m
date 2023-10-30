From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam-fhs and steam-run-fhs
Date: Mon, 30 Oct 2023 16:14:58 +0000
Message-ID: <264382.c1785561383@nixpkgs.nixlore.dev>
In-Reply-To: <264382@nixpkgs.nixlore.dev>
References: <264382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264382#issuecomment-1785561383
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/NixOS/nixpkgs/assets/22727114/152ee3a1-d346-465d-8fd6-88f533584f55)

I think I found the culprit! Really should have rebuilt with `--repair` earlier...

Gonna rebuild again after unpinning the Steam version and see what the result was. Initially rebuilt with `--repair` to try and fix an issue causing Xorg to crash.

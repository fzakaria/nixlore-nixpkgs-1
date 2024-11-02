From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: run systemd-run with / as the working directory
Date: Sat, 02 Nov 2024 17:47:12 +0000
Message-ID: <353079.c2453060550@nixpkgs.nixlore.dev>
In-Reply-To: <353079@nixpkgs.nixlore.dev>
References: <353079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353079#issuecomment-2453060550
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that I am thinking now is if we even need to change the directory. I don't even remember why I set the `--same-dir`.

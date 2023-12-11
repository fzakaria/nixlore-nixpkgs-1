From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufetch: init at 0.3
Date: Mon, 11 Dec 2023 20:25:03 +0000
Message-ID: <266274.c1850833209@nixpkgs.nixlore.dev>
In-Reply-To: <266274@nixpkgs.nixlore.dev>
References: <266274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266274#issuecomment-1850833209
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For fun, I tried to find a better command. This command may work better than `ls /nix/store/*`: `find /nix/store/ -maxdepth 1 -type d | wc -l`. Output for me is: `74041` (which isn't really the amount of packages anyway, but at least the command is equivalent)

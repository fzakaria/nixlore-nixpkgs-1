From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkhunter: init at 1.4.6
Date: Sun, 18 Feb 2024 23:37:42 +0000
Message-ID: <289850.c1951485029@nixpkgs.nixlore.dev>
In-Reply-To: <289850@nixpkgs.nixlore.dev>
References: <289850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289850#issuecomment-1951485029
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @a-n-n-a-l-e-e I would like to ask you about this particular case: the upstream installs the tool by `./installer.sh`. It writes several config file in `$out/etc/rkhunter.conf`. This file should be intended to be edited by the user, but $out will be read-only. How is it possible to manage this case?

good question, and i do not know. i haven't had to deal with this yet in my nixpkgs experience.

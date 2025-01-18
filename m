From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: domainname.service failing to start at boot
Date: Sat, 18 Jan 2025 11:07:13 +0000
Message-ID: <374770.c2599673486@nixpkgs.nixlore.dev>
In-Reply-To: <374770@nixpkgs.nixlore.dev>
References: <374770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374770#issuecomment-2599673486
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you get more logs with `journalctl -xeu domainname.service`?

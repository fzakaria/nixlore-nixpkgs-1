From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hostname --fqdn` broken with nsncd
Date: Sun, 15 Oct 2023 22:21:08 +0000
Message-ID: <261269.c1763519981@nixpkgs.nixlore.dev>
In-Reply-To: <261269@nixpkgs.nixlore.dev>
References: <261269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261269#issuecomment-1763519981
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, actually, I think I'm just talking out of my ass. systemd-resolved seems to be able to cope with this properly when I query it over DNS, so it probably isn't to blame.

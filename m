From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.matrix-appservice-irc: systemd hardening breaks ExecStartPre script
Date: Thu, 14 Dec 2023 04:27:34 +0000
Message-ID: <273929.c1855109893@nixpkgs.nixlore.dev>
In-Reply-To: <273929@nixpkgs.nixlore.dev>
References: <273929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273929#issuecomment-1855109893
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure your channel actually has the backport? What's the contents of the `ExecPreStart` file referred to by `systemctl cat matrix-appservice-irc`?

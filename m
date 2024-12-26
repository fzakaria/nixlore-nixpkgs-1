From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/borgmatic: automatically add binaries required for database dumping
Date: Thu, 26 Dec 2024 02:02:14 +0000
Message-ID: <368229.c2562075142@nixpkgs.nixlore.dev>
In-Reply-To: <368229@nixpkgs.nixlore.dev>
References: <368229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368229#issuecomment-2562075142
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not land yet: the sudo mechanism is not yet ready due to systemd privilege restrictions. I'm in the process of fixing that up by relaxing the restrictions by default iff sudo is required by default, but that'll likely take me a bit more time, while I figure out exactly which hardening parameters I exactly need to disable.

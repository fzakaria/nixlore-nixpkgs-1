From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: harden systemd unit
Date: Sat, 28 Sep 2024 14:28:12 +0000
Message-ID: <339050.c2380657984@nixpkgs.nixlore.dev>
In-Reply-To: <339050@nixpkgs.nixlore.dev>
References: <339050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339050#issuecomment-2380657984
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try adding ReadWritePaths = [ "/var/log" ].

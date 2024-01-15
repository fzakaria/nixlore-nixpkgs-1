From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad VPN block all connections when install as NixOS service
Date: Mon, 15 Jan 2024 18:21:30 +0000
Message-ID: <281102.c1892614844@nixpkgs.nixlore.dev>
In-Reply-To: <281102@nixpkgs.nixlore.dev>
References: <281102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281102#issuecomment-1892614844
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> delete or move the systemd unit file under `/nix/store/7l325vpmx...-unit-mullvad-daemon.service/mullvad-daemon.service`

Don't modify the store by hand!
Doesn't stopping the systemd service have the same effect?

From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager-wait-online.service times out
Date: Sun, 06 Oct 2024 11:11:51 +0000
Message-ID: <296953.c2395397492@nixpkgs.nixlore.dev>
In-Reply-To: <296953@nixpkgs.nixlore.dev>
References: <296953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296953#issuecomment-2395397492
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is most likely a duplicate of https://github.com/NixOS/nixpkgs/issues/180175 which recently got fixed for Tailscale users with https://github.com/NixOS/nixpkgs/pull/344678

The fix has been backported to 24.05 in https://github.com/NixOS/nixpkgs/pull/344678 but is not available on the `nixos-24.05` channel yet

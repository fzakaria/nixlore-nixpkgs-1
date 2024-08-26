From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: New /boot data format
Date: Mon, 26 Aug 2024 14:00:45 +0000
Message-ID: <337089.c2310292531@nixpkgs.nixlore.dev>
In-Reply-To: <337089@nixpkgs.nixlore.dev>
References: <337089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337089#issuecomment-2310292531
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds to me we should (finally) rewrite systemd-boot-builder to properly use bootspec instead.  I think there is some prior work for this in the lanzaboote repo if memory serves me well

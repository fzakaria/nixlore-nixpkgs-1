From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: fix mDNS name resolution
Date: Sun, 28 Jan 2024 13:27:11 +0000
Message-ID: <281819.c1913596449@nixpkgs.nixlore.dev>
In-Reply-To: <281819@nixpkgs.nixlore.dev>
References: <281819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281819#issuecomment-1913596449
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @presto8: Can you show a repro? Because I'm able to successfully `nslookup HOSTNAME_ON_MY_LAN.local` on release-23.11 without this PR. I use systemd-resolved (`services.resolved.enable = true`), if that matters.

Ah, I see a repro in the linked issue, https://github.com/NixOS/nixpkgs/issues/281445. I can also ping host.local on my network. Weird.

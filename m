From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: bring back enablePrivSep option, nixos/release-notes: remove duplicate note
Date: Fri, 11 Oct 2024 10:44:11 +0000
Message-ID: <347578.c2407141219@nixpkgs.nixlore.dev>
In-Reply-To: <347578@nixpkgs.nixlore.dev>
References: <347578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347578#issuecomment-2407141219
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mean building dhcpcd with `enablePrivSep = true`?

Yes, also had to add a few parameters to `AmbientCapabilities` as well.

> As I said earlier, it may be useful on other distros without systemd (hardening).

Ok.

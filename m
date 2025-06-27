From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.netbox-{topology-views,floorplan-plugin}: enable python313 support
Date: Fri, 27 Jun 2025 22:12:08 +0000
Message-ID: <420644.c3014459007@nixpkgs.nixlore.dev>
In-Reply-To: <420644@nixpkgs.nixlore.dev>
References: <420644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420644#issuecomment-3014459007
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, at least nixos-unstable `30a61f056ac492e3b7cdcb69c1e6abdcf00e39cf` does not contain netbox 4.3 yet. It might take some time to go through staging before landing there. I have tested the original PR and it did work oob for my instance.

I will test with `master`, but it might be an issue with a partial override of netbox deps.

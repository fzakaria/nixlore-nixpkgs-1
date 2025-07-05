From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: network.target depends on netdev service directly
Date: Sat, 05 Jul 2025 15:19:34 +0000
Message-ID: <421010.c3039141126@nixpkgs.nixlore.dev>
In-Reply-To: <421010@nixpkgs.nixlore.dev>
References: <421010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421010#issuecomment-3039141126
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What prevents you from migrating away from the scripted networking backend? As it stands we have no clear maintainers for the scripted networking stack and I would rather everyone use a proper network management software, that is maintained outside of nixpkgs.

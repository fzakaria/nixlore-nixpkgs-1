From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual dhcpcd invocation
Date: Tue, 30 Jul 2024 10:11:49 +0000
Message-ID: <331021.c2257986851@nixpkgs.nixlore.dev>
In-Reply-To: <331021@nixpkgs.nixlore.dev>
References: <331021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331021#issuecomment-2257986851
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm just going to close this.  I think there's too much going on where certain configuration _must_ be static vs dynamic and various pieces aren't easily composable, and fixing this cleanly would be a major effort, plus all the networking config being tangled up in different systems (networkd, other network managers).

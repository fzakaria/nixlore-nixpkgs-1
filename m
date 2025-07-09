From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/network-interfaces: wakeOnLan: error: cannot coerce a list to a string: [ "magic" ]
Date: Wed, 09 Jul 2025 12:45:21 +0000
Message-ID: <423402.c3052538328@nixpkgs.nixlore.dev>
In-Reply-To: <423402@nixpkgs.nixlore.dev>
References: <423402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423402#issuecomment-3052538328
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please just migrate to networkd in full, if you can. We are just doing the bare minimum to maintain the networkd wrapper, as you can see.

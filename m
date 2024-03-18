From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Mon, 18 Mar 2024 14:41:01 +0000
Message-ID: <287236.c2004103714@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-2004103714
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just an FYI: I am fiddling with DNS servers on my workplace Netbird instance (which gets connected on-demand - always after my private instance) and seems like the DNS services of Netbird clients are completely exclusive:
- not even non-clashing DNS domains work - only the first client started serves ANY queries through systemd
- the workplace instance works fine after I disabled my private instance and restarted it

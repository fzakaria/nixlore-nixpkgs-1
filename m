From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nebula Failed to start DNS server
Date: Tue, 27 Feb 2024 22:53:04 +0000
Message-ID: <291755.c1967834347@nixpkgs.nixlore.dev>
In-Reply-To: <291755@nixpkgs.nixlore.dev>
References: <291755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291755#issuecomment-1967834347
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if this issue occurs due to the extra hardening lines in the NixOS nebula systemd service definition

Yes, not specifying anything means there's no additional restrictions on the capabilities, while if you specify any, they have to be specified exhaustively.

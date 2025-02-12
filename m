From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Snort: init at 3.6.3.0
Date: Wed, 12 Feb 2025 11:48:48 +0000
Message-ID: <381363.c2653483597@nixpkgs.nixlore.dev>
In-Reply-To: <381363@nixpkgs.nixlore.dev>
References: <381363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381363#issuecomment-2653483597
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is snort2 still a maintained release of snort? I don't know how incompatible snort 3 with snort 2 is, but it would be great to have a end-of-life date for snort 2 so it doesn't just stay around forever.

My proposal is that this will be removed after the 25.05 release is made. both snort2 and the old daq (https://github.com/NixOS/nixpkgs/blob/264707c5722ed06417628cd8e024f9e60edd1193/pkgs/by-name/da/daq/package.nix)

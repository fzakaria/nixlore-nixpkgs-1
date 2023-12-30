From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logseq-webapp: init; logseq-webapp: init at 0.10.3
Date: Sat, 30 Dec 2023 08:31:02 +0000
Message-ID: <273532.r1799537874@nixpkgs.nixlore.dev>
In-Reply-To: <273532@nixpkgs.nixlore.dev>
References: <273532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273532#pullrequestreview-1799537874
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that it can be very hard to build and package apps like Logseq from source, but on the other hand I am not sure how much value there is in just downloading pre-built assets, copying them into the nix store and putting a vhost in front of it.

You mention the service as a benefit, but all options only affect the vhost, there's nothing to configure for logseq here atm.

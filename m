From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpnc-scripts: fix static
Date: Sun, 01 Jun 2025 14:22:22 +0000
Message-ID: <412936.r2885691394@nixpkgs.nixlore.dev>
In-Reply-To: <412936@nixpkgs.nixlore.dev>
References: <412936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412936#pullrequestreview-2885691394
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this `withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd` in plenty of other derivations, but I don't really grok how it "fixes static" ... can you say a bit more in your commit message?

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: fix wait for galera cluster sync to be done
Date: Mon, 17 Feb 2025 20:45:59 +0000
Message-ID: <381333.c2664048336@nixpkgs.nixlore.dev>
In-Reply-To: <381333@nixpkgs.nixlore.dev>
References: <381333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381333#issuecomment-2664048336
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can probably test your setup in 1-2 weeks. You can ask in the channel if you want a quicker review.

I would test at least two scenarios:

1. First node of the cluster: does it also get to state = "Synced", or is the state described differently if there is nothing to sync to?
2. Your setup

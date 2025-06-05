From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alloy: add environmentFile option
Date: Thu, 05 Jun 2025 14:20:56 +0000
Message-ID: <405269.c2944687776@nixpkgs.nixlore.dev>
In-Reply-To: <405269@nixpkgs.nixlore.dev>
References: <405269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405269#issuecomment-2944687776
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not 100% convinced we should (re-)expose every systemd option in the new config namespace, and people can just use `systemd.services.$name.serviceConfig.xxx` directly, but

I don't disagree, just aligned with what other modules generally do, since it's better than fiddling with a systemd unit that is managed/abstracted by the module itself.

As a middle ground, I can imagine having an option that simply deep-merges into the systemd unit managed by the module internally -- and that is ultimately leading to a NixOS module harmonization rabbit hole! :laughing: 

> I also don't see this specific addition to make the situation worse, so merged 😆

Thanks for merging!

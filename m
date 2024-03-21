From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] grafana: 10.2.4 -> 10.2.5, fix CVE-2024-1442
Date: Thu, 21 Mar 2024 12:23:27 +0000
Message-ID: <296193.c2012141884@nixpkgs.nixlore.dev>
In-Reply-To: <296193@nixpkgs.nixlore.dev>
References: <296193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296193#issuecomment-2012141884
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both should be fine on Hydra after a restart now: https://hydra.nixos.org/build/253438382, https://hydra.nixos.org/build/253438486.

Not entirely sure what happened here, but given that Grafana is currently broken on Darwin and the Darwin builder built go-modules first, the error got probably propagated to the Linux builds (it's a FOD, so it's the exact same drv on each system).

From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-interfaces.target
Date: Tue, 05 Dec 2023 21:40:00 +0000
Message-ID: <272169.r1766161011@nixpkgs.nixlore.dev>
In-Reply-To: <272169@nixpkgs.nixlore.dev>
References: <272169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272169#pullrequestreview-1766161011
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is a good idea, thank you!

I looked through [some of the downstream repos](https://github.com/search?type=code&q=-repo%3Anixos%2Fnixpkgs+lang%3Anix+network-interfaces.target+-path%3Anixos%2Fmodules+-path%3Amodules%2Fservices+-path%3Amodules%2Ftasks+-path%3Amodules%2Fsystem+-is%3Afork) and I see a few that are still active (including nixops depending on this unit...), so maybe we should make a short post at https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574 to notify people?

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>

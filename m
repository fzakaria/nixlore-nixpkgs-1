From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles: add xen-guest profile
Date: Mon, 18 Dec 2023 18:52:40 +0000
Message-ID: <275239.c1861330922@nixpkgs.nixlore.dev>
In-Reply-To: <275239@nixpkgs.nixlore.dev>
References: <275239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275239#issuecomment-1861330922
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sound support via `snd_xen_front` might benefit from being conditioned by `sound.enable`

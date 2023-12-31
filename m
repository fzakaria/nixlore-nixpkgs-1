From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.statsd broken
Date: Sun, 31 Dec 2023 10:43:14 +0000
Message-ID: <262289.c1872917330@nixpkgs.nixlore.dev>
In-Reply-To: <262289@nixpkgs.nixlore.dev>
References: <262289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262289#issuecomment-1872917330
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if it's a good idea to reintroduce it, or to just remove the module.

Reintroducing it might be a good idea for the Mastodon package, as it's the system used to get out performance stats : https://docs.joinmastodon.org/admin/config/#statsd

But then, again, you could just use the prometheus statsd exporter and have the same behaviour.

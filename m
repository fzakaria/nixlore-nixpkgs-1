From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set `services.scrutiny.collector.enable` to `true` by default if Scrutiny is enabled
Date: Fri, 21 Jun 2024 18:01:11 +0000
Message-ID: <321388.c2183200230@nixpkgs.nixlore.dev>
In-Reply-To: <321388@nixpkgs.nixlore.dev>
References: <321388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321388#issuecomment-2183200230
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can have the collector running on one machine and web app on another, as with any other client-server model.

True, but I think that's less likely than someone running both on the same machine, and people who want that setup can just set `collector.enable` to `false`. I think it being set to `true` by default is a better out of the box experience, as it will "just work." For example, InfluxDB is enabled by default for this module to make it work out of the box, but you could have your own InfluxDB instance that you want to connect to, so you would just disable it in this module.

> BTW when creating issues about a module, you'll want to tag the applicable maintainers:

Sorry about that.

@jnsgruk

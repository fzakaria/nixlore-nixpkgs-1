From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: fix wait for galera cluster sync to be done
Date: Thu, 13 Feb 2025 23:06:13 +0000
Message-ID: <381333.c2657893125@nixpkgs.nixlore.dev>
In-Reply-To: <381333@nixpkgs.nixlore.dev>
References: <381333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381333#issuecomment-2657893125
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PS: this service currently looks unmaintained, i would adopt it if nobody is against it :)

Good idea. There is a `meta.maintainers` list in the service file (or you add one). To get pinged on changes you also need to add an entry to `ci/OWNERS`

I'll take a look at this fix soon

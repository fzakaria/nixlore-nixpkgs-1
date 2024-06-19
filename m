From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluemap: fix defaults issue with `services.bluemap.host`
Date: Wed, 19 Jun 2024 17:25:08 +0000
Message-ID: <320836.c2179209669@nixpkgs.nixlore.dev>
In-Reply-To: <320836@nixpkgs.nixlore.dev>
References: <320836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320836#issuecomment-2179209669
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we could just remove the default entirely?

I started with that, but went the way I currently did in order to not have a breaking change. If you're OK with breaking any users that were relying on `bluemap.${config.networking.domain}`, I'll gladly update the PR.

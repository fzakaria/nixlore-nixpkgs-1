From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamspeak_client: update pluginsdk
Date: Sat, 28 Sep 2024 08:25:17 +0000
Message-ID: <344608.r2334967864@nixpkgs.nixlore.dev>
In-Reply-To: <344608@nixpkgs.nixlore.dev>
References: <344608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344608#pullrequestreview-2334967864
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't like relying on IA for this as this effectively makes them effectively function as a CDN; all Nix TS3 users will hit this url.

Your git user is broken and/or its email not connected to your GH account.

I prefer to keep my packages not nixfmt'd because it's still in development and produces suboptimal results in some cases and the mass-format will happen anyways when it's ready. But in this case it doesn't look too bad.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>

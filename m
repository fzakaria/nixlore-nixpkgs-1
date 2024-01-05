From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Fri, 05 Jan 2024 00:52:29 +0000
Message-ID: <278050.c1877964812@nixpkgs.nixlore.dev>
In-Reply-To: <278050@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#issuecomment-1877964812
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya, just noticed this PR :wave: In case you're interested, I have a working derivation building Sonarr v4 from source that I threw together for my own use while it was in beta. It's a little rough around the edges, but I figured I'd drop it in here in case it's helpful for the maintainers working on this PR: https://gist.github.com/Sorixelle/0d577d5e8632105be709a643352c0d88

I've given it a quick check with the latest v4 stable release, and it seems to work for that as well. Haven't noticed any major issues using the betas for the past few months I've been using it, so it should hopefully be fine with the new stable releases too.

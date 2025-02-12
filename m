From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnd: 0.18.4 -> 0.18.5
Date: Wed, 12 Feb 2025 19:12:50 +0000
Message-ID: <381509.c2654625108@nixpkgs.nixlore.dev>
In-Reply-To: <381509@nixpkgs.nixlore.dev>
References: <381509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381509#issuecomment-2654625108
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cypherpunk2140 @prusnak

Confirmed that both `lncli getinfo` and the ZEUS Version v0.10.0-alpha1 Node Info screen show:
  - [✅] Implementation Version: `0.18.5-beta commit=`
  - [✅] Synced to Chain: `True`
  - [✅] Synced to Graph: `True`
  - [✅] Block Height: 883466

tested lnd backend: bitcoind v28

From: "andi242" <andi242@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Tue, 22 Apr 2025 06:12:08 +0000
Message-ID: <374771.c2820174538@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2820174538
X-GitHub-Login: andi242
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This test used to fail when `hwdata` was not up-to-date, but the current nixpkgs version should be fine.

cleaned up and rebuilt, still the same error.
it's the same for the 9070xt and 9070xt-new tests. :man_shrugging: 

/edit 
I'm on 24.11 stable if that matters. That should have hwdata 0.390, which might be too old?
can the hwdata version be changed/updated in the script?
sorry, I'm fairly new to nixos :D

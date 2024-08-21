From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 21 Aug 2024 13:10:28 +0000
Message-ID: <324911.c2302021701@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2302021701
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll hammer my remaining BIOS machine (a Dell Inspiron N5050 laptop) until it's forced to work so I can diagnose legacy boot. Unfortunately, that machine has no VT-d, so I'd have no way of knowing if PVH/HVM on BIOS machines are working (though I imagine they probably will work)

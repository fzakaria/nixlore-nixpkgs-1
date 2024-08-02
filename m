From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.netbox-bgp: init at 0.14.0
Date: Fri, 02 Aug 2024 11:45:44 +0000
Message-ID: <312861.c2265183831@nixpkgs.nixlore.dev>
In-Reply-To: <312861@nixpkgs.nixlore.dev>
References: <312861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312861#issuecomment-2265183831
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felbinger I think in terms of compatibility, you should choose whatever the `netbox` package is at, which is currently 3.7. Note that I've opened #331750 recently, so depending on which gets merged first, one of us will have to upgrade netbox-bgp.

From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Tue, 19 Mar 2024 15:47:10 +0000
Message-ID: <292115.c2007540375@nixpkgs.nixlore.dev>
In-Reply-To: <292115@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#issuecomment-2007540375
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the lot of force-pushes, perhaps I should be making more draft commits and squashing them again later.
I've successfully tested the bluetooth headphone config example and the log-level example. The virtual-item/policy one I don't think I'll be able to test and the stream rules for setting a default volume for Celluloid I sadly haven't been able to get to work yet.
Do you perhaps have some ideas for that @K900, or do you think I should just scrap that example for now, as nice as it might be?

Over all the current changes should work for configuring WP 0.5 with `extraConfig` and the example should be okay-ish (minus the ones that I haven't gotten to work)

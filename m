From: "Lcchy" <Lcchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: document iwd and connman in the NixOS manual
Date: Sat, 07 Jun 2025 13:02:49 +0000
Message-ID: <357481.c2952460834@nixpkgs.nixlore.dev>
In-Reply-To: <357481@nixpkgs.nixlore.dev>
References: <357481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357481#issuecomment-2952460834
X-GitHub-Login: Lcchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that I feel should be mentioned in the doc is that with `networking.networkmanager.wifi.backend = "iwd";` , 
`networking.networkmanager.wifi.macAddress` does not seem to take effect anymore. 

I had to set `AddressRandomization = network`  in the iwd config to reenable mac address randomization (it not the default in iwd).

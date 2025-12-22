From: "carsonhenrich" <carsonhenrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: document iwd and connman in the NixOS manual
Date: Mon, 22 Dec 2025 16:52:20 +0000
Message-ID: <357481.c3682906676@nixpkgs.nixlore.dev>
In-Reply-To: <357481@nixpkgs.nixlore.dev>
References: <357481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357481#issuecomment-3682906676
X-GitHub-Login: carsonhenrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing that I feel should be mentioned in the doc is that with networking.networkmanager.wifi.backend = "iwd"; ,
> networking.networkmanager.wifi.macAddress does not seem to take effect anymore.

Working on making the switch from wpa_supplicant now and saw this warning in the wiki (You are a lifesaver). 

I'm curious if it would be helpful to warning if the `networking.networkmanager.wifi.backend` and
`networking.networkmanager.wifi.macAddress` options are set accordingly. While my workflow almost always involves checking the wiki I could see scenarios where the increased visibility could save someone a headache.

Happy to help out on this issue, if desired.

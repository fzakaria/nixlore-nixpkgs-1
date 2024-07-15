From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Mon, 15 Jul 2024 09:55:08 +0000
Message-ID: <279789.c2228116603@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2228116603
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nazarewk do you need any help? I would really like to see your work merged sooner. I have been using it for, like, two months or so, and it's working as expected. The only thing that irritates me is the time-consuming kernel rebuilds 😅

I'll get this PR through after finishing the most immediate work task.

Thought I'd need the original desktop to finish it (I REALLY want to make sure it works end to end after simplifying/removing the code) and for some weird reason the screen registers properly when connected to laptop through [this HUB](https://zenwire.eu/pl/p/HUB-USB-C-10w1-Display-Port-1.4-HDMI-2.1-8K-4K-120Hz-60Hz-Full-HD-144Hz-USB-3.0-SD-Power-Delivery-100W-Macbook-M1-M2-Zenwire/288), but I just got myself a "dumb USB-C to DP" adapter which replicates the same issue on the laptop so it's available for testing.

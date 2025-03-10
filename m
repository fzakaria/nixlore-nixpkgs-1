From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RPCS3 isnt able to interact with controllers (due to missing permissions)
Date: Mon, 10 Mar 2025 02:29:04 +0000
Message-ID: <326155.c2709277289@nixpkgs.nixlore.dev>
In-Reply-To: <326155@nixpkgs.nixlore.dev>
References: <326155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326155#issuecomment-2709277289
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix with `hardware.steam-hardware.enable = true` which adds `udev` rules for controllers like this.

It would be great if this showed up in NixOS options search. For example it allowed my Dualsense controller to pass through, therefore I'd like [this search](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=Dualsense) to get results.

I'm not sure how to do that without manually adding each controller supported to the module doc string, though.

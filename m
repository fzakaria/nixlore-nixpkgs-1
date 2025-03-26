From: "jljusten" <jljusten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-cts: 1.3.10.0 -> 1.4.1.3
Date: Wed, 26 Mar 2025 08:38:23 +0000
Message-ID: <391105.c2753604085@nixpkgs.nixlore.dev>
In-Reply-To: <391105@nixpkgs.nixlore.dev>
References: <391105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391105#issuecomment-2753604085
X-GitHub-Login: jljusten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like `deqp-vksc` does not work correctly at the moment, so I’d also be fine with just dropping it.
> 
> ```shell
> $ deqp-vksc -n dEQP-VKSC.info.device
> …
> FATAL ERROR: Couldn't match tags from sub.qpa Subprocess failed with exit code 0(0) at vktTestPackage.cpp:1009
> ```

Do you have a driver that supports Vulkan SC? I also see a similar error message, but I don't think my driver supports Vulkan SC.

I did as you suggested, and just dropped Vulkan SC support, rather than creating a new package for it. Perhaps we can add the separate package in the future if we can get a way to confirm that it is working.

I also updated the package from 1.4.1.2 to a new 1.4.1.3 tag.

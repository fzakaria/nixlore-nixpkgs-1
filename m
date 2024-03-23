From: "tw0flower" <tw0flower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rtl-sdr-blog
Date: Sat, 23 Mar 2024 10:03:41 +0000
Message-ID: <279621.c2016433906@nixpkgs.nixlore.dev>
In-Reply-To: <279621@nixpkgs.nixlore.dev>
References: <279621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279621#issuecomment-2016433906
X-GitHub-Login: tw0flower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have installed both and while the rtl-sdr-osmocom package did allow me to receive signal from the dongle, it was overly saturated. Even with a 0 db gain the waterfall in SDR++ was bright yellow.

On the other hand, with the packageOverride @nonnull-ca describes, I was able to use the dongle. 

Did you do anything specific to make it work @crazyminecuber ?

I also think it would be nice to have the rtl-sdr-blog modified library available as a binary. While most CLI applications and SDR++ are fairly okay to build I had to give up on building SDRAngel on an older laptop as it would have taken hours for the build to finish.

I couldn't find any discussions about integrating the specific modifications made by the rtl-sdr-blog team to the upstream osmocom version and so I'm doubtful it will happen in the near future.

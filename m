From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Sat, 20 Jul 2024 21:54:59 +0000
Message-ID: <279789.c2241305567@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2241305567
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all so much for the hard work on this! I had a BenQ XL2420G that worked with nvidia but on not AMD. Confirmed that its all good now with:

```
  hardware.display.edid.linuxhw."XL2420G_2014" = ["XL2420G" "2014"];
  hardware.display.outputs."DP-2".edid = "XL2420G_2014.bin";
  hardware.display.outputs."DP-2".mode = "e";
```

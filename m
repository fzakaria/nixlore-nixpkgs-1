From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sun, 17 Mar 2024 18:33:28 +0000
Message-ID: <294641.c2002567888@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-2002567888
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great work !
> 
> I would put the securityWrapper part - the root capabilities - under a boolean flag as sunshine would work anyway.

Yeah, good idea -- technically it is required for KMS capture ([see docs for reference](https://docs.lizardbyte.dev/projects/sunshine/en/latest/about/advanced_usage.html#capture)), but making it not on by default makes someone intentionally give this service that capability.

From: "sergeykranga" <sergeykranga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.05: EC2 Instance Status Check failure when using gp3 volumes and enabling cloud-init
Date: Wed, 20 Dec 2023 12:41:53 +0000
Message-ID: <268986.c1864409720@nixpkgs.nixlore.dev>
In-Reply-To: <268986@nixpkgs.nixlore.dev>
References: <268986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268986#issuecomment-1864409720
X-GitHub-Login: sergeykranga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure there is no firewall or security group rule messing with DHCP traffic?
> 
> I have a feeling the GP3/GP2 thing is a red herring and instead cloud-init is doing something that breaks your network setup

i am telling that to myself all the time but after verifying multiple times, it really works with standard volumes, and doesn't work with gp2/gp3. the network setup is the same in all cases

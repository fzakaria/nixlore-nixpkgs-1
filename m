From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Tue, 24 Sep 2024 05:29:57 +0000
Message-ID: <341058.c2370222466@nixpkgs.nixlore.dev>
In-Reply-To: <341058@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#issuecomment-2370222466
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In response to a request for help on Matrix, I built the disk image following the instructions at http://jackkelly.name/blog/archives/2020/08/30/building_and_importing_nixos_amis_on_ec2/index.html, uploaded it to S3, imported it to an EBS snapshot, created an AMI from it, launched an instance from the AMI, and SSH'd into it as `root`. Does that help?

I did not provide any explicit NixOS configuration.

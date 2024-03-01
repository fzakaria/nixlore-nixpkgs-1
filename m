From: "Sleepful" <Sleepful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `amazon-ec2-amis.nix` is out of date and 23.11 AMIs have not been built yet
Date: Fri, 01 Mar 2024 20:17:42 +0000
Message-ID: <285881.c1973854094@nixpkgs.nixlore.dev>
In-Reply-To: <285881@nixpkgs.nixlore.dev>
References: <285881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285881#issuecomment-1973854094
X-GitHub-Login: Sleepful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I found `ami-01ddbf9f89efa2eb7` by looking at the AMIs from the same owner (id `080433136561`) as one of the offical AMIs that _could_ be found sometime in the past in https://nixos.org/download.html#nixos-amazon 

now thereof page has empty fields in the AWS AMI section and it can be really confusing for new users.

The AMI name I mentioned is `NixOS-23.05.555.52869451b83-aarch64-linux` and it does not show in the mentioned list https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/amazon-ec2-amis.nix

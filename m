From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMI ami-0fc7825fe890f87d1 (NixOS 23.05) missing from AWS region eu-west-1
Date: Mon, 21 Oct 2024 07:17:57 +0000
Message-ID: <307519.c2425821078@nixpkgs.nixlore.dev>
In-Reply-To: <307519@nixpkgs.nixlore.dev>
References: <307519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307519#issuecomment-2425821078
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The website has been updated with new instructions since 24.05

AMIs are uploaded to a different account now and amazon-ec2-amis.nix is deprecated.

See the new instructions on the website: https://nixos.org/download/#nixos-amazon

This was also mentioned in the release notes on 24.05
https://nixos.org/manual/nixos/stable/release-notes#sec-release-24.05-highlights


I'll actually delete that file you're linking to stop confusion.

As what happened to `eu-west-1` 23.05 image  I'm pretty sure it accidentally got wiped when the infra team was cleaning up.   But in general we reserve the right to garbage collect old images. (Amazon even forces a one year deprecation cycle for new images so everything will eventually disappear)

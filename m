From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazon-ec2-amis: Add NixOS 23.11
Date: Thu, 14 Mar 2024 07:04:41 +0000
Message-ID: <292886.c1996695736@nixpkgs.nixlore.dev>
In-Reply-To: <292886@nixpkgs.nixlore.dev>
References: <292886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292886#issuecomment-1996695736
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically AMIs are constantly uploaded now for every channel bump. They differ in that the one is newer than the other.

The one on the PR is the one uploaded at the time of the PR. The amis are automatically kept up to date.

I am not gonna update amazon-ec2-amis.nix anymore.

If you want to find out the latest AMI use the website in question.

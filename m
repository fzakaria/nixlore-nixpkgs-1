From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.93.0 -> 3.99.0
Date: Sat, 13 Apr 2024 22:24:11 +0000
Message-ID: <278319.c2053778690@nixpkgs.nixlore.dev>
In-Reply-To: <278319@nixpkgs.nixlore.dev>
References: <278319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278319#issuecomment-2053778690
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 278319` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.pulumi-aws
- python311Packages.pulumi-aws.dist
- python312Packages.pulumi-aws
- python312Packages.pulumi-aws.dist

  16 packages built:

- pulumi
- pulumiPackages.pulumi-language-go
- pulumiPackages.pulumi-language-nodejs
- pulumiPackages.pulumi-language-python
- python311Packages.pulumi
- python311Packages.pulumi-aws-native
- python311Packages.pulumi-aws-native.dist
- python311Packages.pulumi-azure-native
- python311Packages.pulumi-azure-native.dist
- python311Packages.pulumi-command
- python311Packages.pulumi-command.dist
- python311Packages.pulumi-random
- python311Packages.pulumi-random.dist
- python311Packages.pulumi.dist
- python312Packages.pulumi
- python312Packages.pulumi.dist

build failures expected

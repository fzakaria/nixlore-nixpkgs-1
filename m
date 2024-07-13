From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.99.0 -> 3.122.0
Date: Sat, 13 Jul 2024 20:16:01 +0000
Message-ID: <325527.c2227093449@nixpkgs.nixlore.dev>
In-Reply-To: <325527@nixpkgs.nixlore.dev>
References: <325527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325527#issuecomment-2227093449
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325527` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  17 packages failed to build:

- pulumi
- python311Packages.pulumi
- python311Packages.pulumi-aws
- python311Packages.pulumi-aws.dist
- python311Packages.pulumi.dist
- python312Packages.pulumi
- python312Packages.pulumi-aws
- python312Packages.pulumi-aws-native
- python312Packages.pulumi-aws-native.dist
- python312Packages.pulumi-aws.dist
- python312Packages.pulumi-azure-native
- python312Packages.pulumi-azure-native.dist
- python312Packages.pulumi-command
- python312Packages.pulumi-command.dist
- python312Packages.pulumi-random
- python312Packages.pulumi-random.dist
- python312Packages.pulumi.dist

  3 packages built:

- pulumiPackages.pulumi-language-go
- pulumiPackages.pulumi-language-nodejs
- pulumiPackages.pulumi-language-python

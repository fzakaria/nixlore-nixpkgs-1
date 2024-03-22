From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.aws-lambda-builders: disable failing tests
Date: Fri, 22 Mar 2024 07:56:32 +0000
Message-ID: <297974.c2014534767@nixpkgs.nixlore.dev>
In-Reply-To: <297974@nixpkgs.nixlore.dev>
References: <297974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297974#issuecomment-2014534767
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 297974` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- pacu
- pacu.dist
- python311Packages.dsnap
- python311Packages.dsnap.dist
- python312Packages.dsnap
- python312Packages.dsnap.dist

  6 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- python311Packages.aws-lambda-builders
- python311Packages.aws-lambda-builders.dist
- python312Packages.aws-lambda-builders
- python312Packages.aws-lambda-builders.dist

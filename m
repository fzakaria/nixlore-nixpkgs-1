From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.opensearch-py: 2.3.2 -> 2.4.1
Date: Thu, 16 Nov 2023 00:51:05 +0000
Message-ID: <267772.c1813532331@nixpkgs.nixlore.dev>
In-Reply-To: <267772@nixpkgs.nixlore.dev>
References: <267772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267772#issuecomment-1813532331
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

awswrangler is broken through redshift-connector on master.

Result of `nixpkgs-review pr 267772` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.awswrangler
- python310Packages.awswrangler.dist
- python311Packages.awswrangler
- python311Packages.awswrangler.dist

  4 packages built:

- python310Packages.opensearch-py
- python310Packages.opensearch-py.dist
- python311Packages.opensearch-py
- python311Packages.opensearch-py.dist

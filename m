From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_20: remove
Date: Fri, 20 Oct 2023 09:34:30 +0000
Message-ID: <262229.c1772400924@nixpkgs.nixlore.dev>
In-Reply-To: <262229@nixpkgs.nixlore.dev>
References: <262229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262229#issuecomment-1772400924
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails eval:

       error: evaluation aborted with the following error message: 'Function called without required argument "protobuf3" at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-6/pkgs/development/python-modules/ledgerwallet/default.nix:14, did you mean "protobuf" or "protobufc"?'

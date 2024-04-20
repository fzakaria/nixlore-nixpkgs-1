From: "nokazn" <nokazn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proto: 0.34.3 -> 0.34.4
Date: Sat, 20 Apr 2024 01:23:26 +0000
Message-ID: <305397.r2012939825@nixpkgs.nixlore.dev>
In-Reply-To: <305397@nixpkgs.nixlore.dev>
References: <305397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305397#pullrequestreview-2012939825
X-GitHub-Login: nokazn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works fine on aarch64-darwin.

```sh
$ /nix/store/bsfdcvk1vxpq7vnpbb3jvi0rjld0r3ph-proto-0.34.4/bin/proto --version
proto 0.34.4

$ /nix/store/bsfdcvk1vxpq7vnpbb3jvi0rjld0r3ph-proto-0.34.4/bin/proto install node lts
Node.js 20.12.2 has been installed to ~/.proto/tools/node/20.12.2!
npm 10.5.0 has been installed to ~/.proto/tools/npm/10.5.0!

Reviewed-by: nokazn <nokazn@users.noreply.github.com>

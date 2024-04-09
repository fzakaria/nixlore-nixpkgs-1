From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_9: remove due to age
Date: Tue, 09 Apr 2024 04:55:26 +0000
Message-ID: <302750.c2044146886@nixpkgs.nixlore.dev>
In-Reply-To: <302750@nixpkgs.nixlore.dev>
References: <302750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302750#issuecomment-2044146886
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can remove this too:
https://github.com/NixOS/nixpkgs/blob/34852ddf5e9203075805af70c3e556292c03ddb3/pkgs/build-support/cc-wrapper/default.nix#L565-L569

and should add aliases and an entry in pkgs/test/default.nix. see:
https://github.com/NixOS/nixpkgs/pull/283591/files#diff-308706790568e4d1381f5ab493c6eed2c30917e88ec06ae08d4ba9f049e8b64a

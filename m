From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: don't override meta.position
Date: Thu, 25 Jul 2024 13:14:42 +0000
Message-ID: <329900.c2250297217@nixpkgs.nixlore.dev>
In-Reply-To: <329900@nixpkgs.nixlore.dev>
References: <329900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329900#issuecomment-2250297217
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a diff of 
`nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f ./. -qaP --json --show-trace --meta --no-allow-import-from-derivation | jq 'to_entries[]|"\(.key): \(.value.meta.position)"' -r | sort`

https://gist.github.com/pbsds/ccd24294cd6b77ea0c9f48d01b39abc5

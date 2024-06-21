From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scrutiny: use genJqSecretsReplacementSnippet
Date: Fri, 21 Jun 2024 01:24:09 +0000
Message-ID: <320672.c2181815153@nixpkgs.nixlore.dev>
In-Reply-To: <320672@nixpkgs.nixlore.dev>
References: <320672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320672#issuecomment-2181815153
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@poperigby no, it doesn't.
https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/utils.nix#L214-L247
`genJqSecretsReplacementSnippet` uses `jq` in script to pass the secrets to config file, which is done in systemd service `preStart` phase

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There is no way to let nixpkgs.buildPackages.fetchurl which is curl to use proxy
Date: Thu, 26 Dec 2024 10:18:51 +0000
Message-ID: <368285.c2562406577@nixpkgs.nixlore.dev>
In-Reply-To: <368285@nixpkgs.nixlore.dev>
References: <368285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368285#issuecomment-2562406577
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you read `man nix.conf`? It specifically tells you about `impure-env` configuration value in `nix.conf` suitable for setting `https_proxy` for a builder (which has different environment compared to the daemon itself)

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nix 2.24.1; nixVersions.latest: 2.23.3 -> 2.24.1
Date: Sat, 03 Aug 2024 17:50:31 +0000
Message-ID: <331720.c2267085362@nixpkgs.nixlore.dev>
In-Reply-To: <331720@nixpkgs.nixlore.dev>
References: <331720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331720#issuecomment-2267085362
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica `nil` fails to build due to `nix __dump-builtins` returning an error now. It was removed in https://github.com/NixOS/nix/pull/8330.

From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: 2023.10.1 -> 2023.12.0
Date: Thu, 07 Dec 2023 22:30:18 +0000
Message-ID: <272541.r1771237995@nixpkgs.nixlore.dev>
In-Reply-To: <272541@nixpkgs.nixlore.dev>
References: <272541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272541#pullrequestreview-1771237995
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified build and basic functionality of desktop app.

Verified build and `bw --help` for CLI.

I did build by cherry-picking these commits onto nixos-unstable (2c7f3c0fb7c08a0814627611d9d7d45ab6d75335) branch since didn’t feel like waiting for electron to build.

Reviewed-by: amarshall <amarshall@users.noreply.github.com>

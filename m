From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sql-proxy: 2.9.0 -> 2.11.4
Date: Tue, 18 Jun 2024 17:58:10 +0000
Message-ID: <320484.r2126163482@nixpkgs.nixlore.dev>
In-Reply-To: <320484@nixpkgs.nixlore.dev>
References: <320484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320484#pullrequestreview-2126163482
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, while already updating would you mind adding the shell completions using `cloud-sql-proxy completion`? You can do something similar to the [containerlab package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/networking/containerlab/default.nix#L30). Otherwise this update looks good to me.

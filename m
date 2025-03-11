From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] exegol: 4.3.9 -> 4.3.10
Date: Tue, 11 Mar 2025 21:15:07 +0000
Message-ID: <389092.c2715724033@nixpkgs.nixlore.dev>
In-Reply-To: <389092@nixpkgs.nixlore.dev>
References: <389092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389092#issuecomment-2715724033
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there,

A couple of requests to get this ready for review:
1. Please change the title to `exegol: 4.3.9 -> 4.3.10`
2. Please run `nix-shell -p nixfmt-rfc-style -i "run nixfmt pkgs/by-name/ex/exegol/package.nix` to format the package file.
3. Once formatted, run `git push --force-with-lease` to replace this copy with a formatted one. 

Also, make sure it builds with `nix-build -A exegol`. Notice the output path (it looks like `/nix/store/123456789-exegol` and run it by copying and pasting the output path + /bin/exegol. It will look something like this: `/nix/store/123456789-exegol/bin/exegol`)

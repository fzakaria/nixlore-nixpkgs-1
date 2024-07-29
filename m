From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 29 Jul 2024 13:01:34 +0000
Message-ID: <313497.c2255875938@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2255875938
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron we may want to skip the parsing check of nixpkgs-check-by-name on `nixos-option.nix` file, which is not used here but will be installed into the package. Is this currently possible?

(I don't want to rename it to `nixos-option.nix.in`, as I still want some CI checks on this, like `nixf-tidy`, and my editor won't highlight it by default)

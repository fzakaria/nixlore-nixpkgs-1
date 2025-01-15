From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/eval-config: Add warning when masking pkgs
Date: Wed, 15 Jan 2025 04:35:34 +0000
Message-ID: <349453.c2591631904@nixpkgs.nixlore.dev>
In-Reply-To: <349453@nixpkgs.nixlore.dev>
References: <349453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349453#issuecomment-2591631904
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pandapip1 there is no `pkgsReadOnly` in `nixpkgs.nixosModules`, module is called `readOnlyPkgs`

From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ltris: 1.2.8 -> 2.0.3; adopt
Date: Sat, 19 Apr 2025 02:19:31 +0000
Message-ID: <396087.c2816469675@nixpkgs.nixlore.dev>
In-Reply-To: <396087@nixpkgs.nixlore.dev>
References: <396087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396087#issuecomment-2816469675
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to struggle on darwin
https://hydra.nixos.org/job/nixpkgs/trunk/ltris.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/ltris.x86_64-darwin

please mark it broken on darwin or reduce the supported platforms

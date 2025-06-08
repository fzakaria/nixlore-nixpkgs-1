From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Sun, 08 Jun 2025 14:46:04 +0000
Message-ID: <386060.c2954116894@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2954116894
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was most likely due to AppArmor upgraded from 4.0.3 to 4.1.0, which [updated parser with a list of valid first character](https://gitlab.com/apparmor/apparmor/-/commit/8fe75b8e9cb16c216f098988e3d78126bf16d4c2#46d513b2eb9e5ab1925aad8cc5cf2c379b0afb8b_258_258).

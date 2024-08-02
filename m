From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM crash
Date: Fri, 02 Aug 2024 13:18:22 +0000
Message-ID: <330027.c2265389827@nixpkgs.nixlore.dev>
In-Reply-To: <330027@nixpkgs.nixlore.dev>
References: <330027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330027#issuecomment-2265389827
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @jtojnar , running a full `nix-store --verify --check-contents --repair` fixed all the issues

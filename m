From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove EOL OpenJDK versions
Date: Mon, 27 May 2024 13:59:25 +0000
Message-ID: <313210.c2133546356@nixpkgs.nixlore.dev>
In-Reply-To: <313210@nixpkgs.nixlore.dev>
References: <313210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313210#issuecomment-2133546356
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we remove End-of-Life (EOL) OpenJDK versions?

I'm in favor (as a first step we should probably mark them 'insecure' to give people still relying on them a heads-up?)

> This approach would simplify JDK maintenance within nixpkgs. Users who require an EOL version, such as Java 16, could still access it through the Temurin JDK

Temurin Java 16 seems *also* unsupported, though (https://adoptium.net/support/), so we should probably eventually drop those as well? Ideally we should have no software in nixpkgs that relies on unsupported versions, and out-of-tree projects that still use such software could use something like https://codeberg.org/raboof/nix-jabba

From: "Hunkarada" <Hunkarada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle is broken after glibc update (under steam-run)
Date: Fri, 05 Apr 2024 17:02:00 +0000
Message-ID: <301798.c2040269407@nixpkgs.nixlore.dev>
In-Reply-To: <301798@nixpkgs.nixlore.dev>
References: <301798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301798#issuecomment-2040269407
X-GitHub-Login: Hunkarada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after rolling back I can confirm, that bug appeared at current version of nixos-unstable (https://github.com/NixOS/nixpkgs/commit/fd281bd6b7d3e32ddfa399853946f782553163b5)

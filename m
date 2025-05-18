From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles-unwrapped: 51.17 -> 51.21
Date: Sun, 18 May 2025 22:55:23 +0000
Message-ID: <403938.c2889257279@nixpkgs.nixlore.dev>
In-Reply-To: <403938@nixpkgs.nixlore.dev>
References: <403938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403938#issuecomment-2889257279
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought we already had `gamemode` as a dependency, but turns out we don't.
I can repro after disabling `programs.gamemode.enable`, and adding `gamemode` to `propagatedBuildInputs` does fix this.
I pushed this in https://github.com/NixOS/nixpkgs/pull/408450.

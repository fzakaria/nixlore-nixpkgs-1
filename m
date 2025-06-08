From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openra depends on insecure dotnet-runtime-wrapped-6.0.36
Date: Sun, 08 Jun 2025 16:02:52 +0000
Message-ID: <360335.c2954153077@nixpkgs.nixlore.dev>
In-Reply-To: <360335@nixpkgs.nixlore.dev>
References: <360335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360335#issuecomment-2954153077
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that since #395209 got merged, you should now be able to use the `bleed` release of openra (`openraPackages.engines.bleed`), which uses .NET 8, and should no cause the security error.

I'll leave this issue open until `openra` updates the `release` version to .NET 8.

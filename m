From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openra depends on insecure dotnet-runtime-wrapped-6.0.36
Date: Tue, 01 Apr 2025 15:17:25 +0000
Message-ID: <360335.c2769727830@nixpkgs.nixlore.dev>
In-Reply-To: <360335@nixpkgs.nixlore.dev>
References: <360335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360335#issuecomment-2769727830
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created https://github.com/NixOS/nixpkgs/pull/395209, which should help with this issue. If you don't want to enable insecure packages, you can use `openraPackages.engines.bleed` (added in the mentioned PR) to use the newest `bleed` version, which uses .NET 8.

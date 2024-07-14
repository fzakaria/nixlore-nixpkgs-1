From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose stage0 vmr derivations
Date: Sun, 14 Jul 2024 00:04:11 +0000
Message-ID: <326815.c2227142739@nixpkgs.nixlore.dev>
In-Reply-To: <326815@nixpkgs.nixlore.dev>
References: <326815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326815#issuecomment-2227142739
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI @NixOS/dotnet

I couldn't find anything exactly like this in nixpkgs, but it's useful for testing the stage0 derivations.  For example `dotnetCorePackages.dotnet_8.stage0.sdk.tests`.

From: "BuyMyMojo" <BuyMyMojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Couldn't find a valid ICU package installed on the system
Date: Fri, 28 Mar 2025 03:22:56 +0000
Message-ID: <393332.c2760085663@nixpkgs.nixlore.dev>
In-Reply-To: <393332@nixpkgs.nixlore.dev>
References: <393332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393332#issuecomment-2760085663
X-GitHub-Login: BuyMyMojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix shell github:NixOS/nixpkgs/nixos-unstable#godot-mono --debug` tells me I still get this issue with `github:NixOS/nixpkgs/698214a32beb4f4c8e3942372c694f40848b360d`.

> I tried making a C# test project

for a quick reference, I am unable to get to that point without `DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1`.

with that env var set to 1 I can run .net projects just fine. I quickly tested by downloading [this](https://github.com/Jaete/TCG-Hand-Layout/) template from the asset library and was able to run it. I'm not entirely sure what downside having that set to 1 will do just yet

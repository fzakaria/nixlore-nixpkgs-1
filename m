From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose stage0 vmr derivations
Date: Sat, 07 Sep 2024 01:39:35 +0000
Message-ID: <326815.c2334992046@nixpkgs.nixlore.dev>
In-Reply-To: <326815@nixpkgs.nixlore.dev>
References: <326815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326815#issuecomment-2334992046
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I couldn't find anything exactly like this in nixpkgs, but it's useful for testing the stage0 derivations.  For example `dotnetCorePackages.dotnet_8.stage0.sdk.tests`.

Maybe a dumb question, but what's the point of testing stage0? Wouldn't this be covered by testing the final package?

From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: update dotnet 6/7/8 with april 2024 updates
Date: Tue, 16 Apr 2024 10:27:53 +0000
Message-ID: <304385.c2058759210@nixpkgs.nixlore.dev>
In-Reply-To: <304385@nixpkgs.nixlore.dev>
References: <304385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304385#issuecomment-2058759210
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the issue seems to be that garnet targets .NET 6.0, 7.0 and 8.0 but the derivation only has a dependency on .NET 8.0 so it doesn't find any deps for 6.0 and 7.0.

I think this can be merged and we fix garnet on a subsequent PR (I'm working on it and should be able to put it up soon), what do you think @corngood?

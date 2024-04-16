From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: update dotnet 6/7/8 with april 2024 updates
Date: Tue, 16 Apr 2024 14:27:13 +0000
Message-ID: <304385.c2059230797@nixpkgs.nixlore.dev>
In-Reply-To: <304385@nixpkgs.nixlore.dev>
References: <304385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304385#issuecomment-2059230797
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strange. I had no problem running `$(nix-build -A garnet.fetch-deps)`. `fetch-deps` isn't run in a pure environment, so maybe it's something system specific?

It might've been, it was interesting that the issue was in msbuild trying to get the current working directory, so I have no idea what was going wrong 😓

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.combinePackages: add "metadata" to linked paths
Date: Tue, 08 Apr 2025 12:07:53 +0000
Message-ID: <396181.c2786221743@nixpkgs.nixlore.dev>
In-Reply-To: <396181@nixpkgs.nixlore.dev>
References: <396181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396181#issuecomment-2786221743
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oatberry I just noticed that the commit message (and PR title) starts with `dotnet sdk:`, which doesn't correspond to a package name.  Could you change it to `dotnetCorePackages.combinePackages: add "metadata" to linked paths`?

ofborg uses the prefix to determine what to build.

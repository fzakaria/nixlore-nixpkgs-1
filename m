From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csdevkit: fix .NET patching
Date: Tue, 06 May 2025 13:56:17 +0000
Message-ID: <404404.c2854679009@nixpkgs.nixlore.dev>
In-Reply-To: <404404@nixpkgs.nixlore.dev>
References: <404404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404404#issuecomment-2854679009
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a lot of duplicate code with the other PR. Can we just make this a 'patch dotnet binaries' hook?

I plan to in the future, but for now I just want to get these extensions working as the hook will need more testing and (probably) quite a bit of bikeshedding.

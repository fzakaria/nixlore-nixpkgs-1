From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix fetchDeps null handling
Date: Tue, 16 Jul 2024 17:03:51 +0000
Message-ID: <327590.c2231412561@nixpkgs.nixlore.dev>
In-Reply-To: <327590@nixpkgs.nixlore.dev>
References: <327590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327590#issuecomment-2231412561
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That script doesn't succeed, though, because necessary packages have vanished from the upstream repos.

What error are you getting exactly?  I checked out this PR, ran `$(nix-build -A azure-functions-core-tools.fetch-deps)`, and got a valid deps.nix.

I even did the same on darwin and it worked :thinking:

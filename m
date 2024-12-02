From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added dotnet-ef - the core tool of .NET Entity Framework
Date: Mon, 02 Dec 2024 22:42:31 +0000
Message-ID: <361198.c2513129098@nixpkgs.nixlore.dev>
In-Reply-To: <361198@nixpkgs.nixlore.dev>
References: <361198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361198#issuecomment-2513129098
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only problem I see here is that the commit messages are non-standard.  The new package should be `[package name]: init at [version]`, and the maintainer commit should probably be prefixed with the module name.  Take a look at the history of that file for guidance.

Same goes for the other PR you mentioned, but we might as well finish one of them and rebase the other to remove the maintainer commit.

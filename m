From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 15:11:59 +0000
Message-ID: <296134.c2040056605@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040056605
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd just like to keep using `dotnet nuget` for as much as possible rather than trying to duplicate the logic it uses.

> With this PR you don't have to provide the path, but can override it if you want, but most importantly it correctly restores packages from a non-standard feed.

It should also be able to use non-standard feeds if they are in the nuget.config in the project that it uses.

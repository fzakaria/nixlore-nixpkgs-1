From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet: add SRI hash support to dotnet packages
Date: Thu, 04 Jul 2024 13:18:45 +0000
Message-ID: <324526.c2208973882@nixpkgs.nixlore.dev>
In-Reply-To: <324526@nixpkgs.nixlore.dev>
References: <324526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324526#issuecomment-2208973882
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is `maintainers/scripts/update-dotnet-lockfiles.nix`, which could be helpful in removing sha256.  It will however update dependencies for a lot of things.

FYI @NixOS/dotnet

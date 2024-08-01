From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `finalAttrs` support
Date: Thu, 01 Aug 2024 00:51:56 +0000
Message-ID: <331398.c2261732911@nixpkgs.nixlore.dev>
In-Reply-To: <331398@nixpkgs.nixlore.dev>
References: <331398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331398#issuecomment-2261732911
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to take this over, but I'm honestly not sure what I'd do differently.  As for testing, we could have a test similar to `pkgs/test/dotnet/structured-attrs` to test function vs attrs, or we could just include a commit that makes `nexusmods-app` use it.

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: default to source-built sdk/runtimes
Date: Sun, 08 Dec 2024 01:39:18 +0000
Message-ID: <363008.c2525373395@nixpkgs.nixlore.dev>
In-Reply-To: <363008@nixpkgs.nixlore.dev>
References: <363008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363008#issuecomment-2525373395
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the runtime doesn't have those release channels, maybe we can use the source-build for them and then use the binary one for the SDK?

That's what will happen for `dotnet-runtime`.  We could potentially go a step further and overwrite the embedded runtime in the SDK packages.  Maybe even symlink it sort of like `combinePackages`.

That would allow us to dependably patch the runtime.

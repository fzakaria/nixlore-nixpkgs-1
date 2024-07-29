From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.10.0-2.24124.2 -> 4.12.0-1.24378.2
Date: Mon, 29 Jul 2024 11:22:36 +0000
Message-ID: <330683.r2204661531@nixpkgs.nixlore.dev>
In-Reply-To: <330683@nixpkgs.nixlore.dev>
References: <330683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330683#pullrequestreview-2204661531
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think it's a mistake to downgrade a package from source-built to binary, especially if there's reason to expect it to be fixed upstream.

I'll take a look at the darwin problem, but if it can't be solved, I think I'd rather see a separate `csharp-ls-bin` package added.

> On the other hand, we already rely on them when downloading nuget dependencies for any dotnet project.

I hope this will improve, but it's going to require adding add source-built dependencies to nixpkgs.

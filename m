From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Mon, 25 Aug 2025 20:09:20 +0000
Message-ID: <326335.c3221590262@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-3221590262
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mono/msbuild/ is archived, but that's because the repository was moved to https://github.com/dotnet/msbuild/. So it does still exist, and is actively maintained.

Having a separate `msbuild` package is necessary for legacy .NET Framework projects which use `mono` as their runtime. Modern .NET (Core) projects can use `dotnet` (or `dotnet msbuild`) directly.

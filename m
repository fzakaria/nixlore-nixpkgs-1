From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Mon, 25 Aug 2025 20:13:58 +0000
Message-ID: <326335.c3221604753@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-3221604753
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I didn't realise that `msbuild` is the mono version.

> https://github.com/mono/msbuild/ is archived, but that's because the repository was moved to https://github.com/dotnet/msbuild/. So it does still exist, and is actively maintained.

But we're still talking about the `msbuild` package which is using the former repo:

https://download.mono-project.com/sources/msbuild/msbuild-${version}.tar.xz

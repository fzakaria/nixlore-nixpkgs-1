From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dafny` is not reproducible
Date: Sun, 24 Nov 2024 22:27:09 +0000
Message-ID: <358804.c2496278053@nixpkgs.nixlore.dev>
In-Reply-To: <358804@nixpkgs.nixlore.dev>
References: <358804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358804#issuecomment-2496278053
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only use C#, but my understanding is MSBuild handles most r13y problems when `$(ContinuousIntegrationBuild)` is `true`, which is set [here](https://github.com/NixOS/nixpkgs/blob/2ab65ea56b1e466138ac4e91301714ea88cfe70b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh#L63-L64) (along with `$(Deterministic)` which I think only affects CSC?). But I'm seeing related issues still open in .NET repos, so maybe there's a bug in the SDK.

I can put the assembly diffs in a Gist if you really want.

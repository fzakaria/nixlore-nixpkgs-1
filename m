From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.4.3 -> 7.5.3 and use non-EOL dotnet
Date: Thu, 10 Apr 2025 05:04:29 +0000
Message-ID: <378332.c2791568925@nixpkgs.nixlore.dev>
In-Reply-To: <378332@nixpkgs.nixlore.dev>
References: <378332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378332#issuecomment-2791568925
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems upstream released new versions and they fail to build using `dotnet-sdk = dotnetCorePackages.sdk_8_0; dotnet-runtime = dotnetCorePackages.runtime_8_0;`

Unfortunately I'm having internet issues so it might be a bit of time before I can look at this.

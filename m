From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {bintools-wrapper,cc-wrapper}: factor out Darwin SDK logic, allow paths relative to the Darwin SDK
Date: Sat, 26 Oct 2024 12:17:49 +0000
Message-ID: <351315.c2439556801@nixpkgs.nixlore.dev>
In-Reply-To: <351315@nixpkgs.nixlore.dev>
References: <351315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351315#issuecomment-2439556801
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve confirmed that `dotnetCorePackages.dotnet_{8,9}.sdk` build successfully with this change without any further hacks.

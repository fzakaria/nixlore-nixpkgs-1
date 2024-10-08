From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}: ensure build can find the Swift overlay
Date: Tue, 08 Oct 2024 00:31:08 +0000
Message-ID: <346968.c2398290202@nixpkgs.nixlore.dev>
In-Reply-To: <346968@nixpkgs.nixlore.dev>
References: <346968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346968#issuecomment-2398290202
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been able to build all the SDK tests on darwin, including AOT, so I'm just wondering if there's a way we can get test coverage of the problem.

I just tested this again on master, and `dotnetCorePackages.dotnet_9.sdk.tests.aot` works.  I figured this would either fix the SDK build itself, or that test.

Should I be testing on the target branch of this PR?

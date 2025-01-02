From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix linux build of dotnetCorePackages.dotnet_8
Date: Thu, 02 Jan 2025 19:04:29 +0000
Message-ID: <370333.c2568238763@nixpkgs.nixlore.dev>
In-Reply-To: <370333@nixpkgs.nixlore.dev>
References: <370333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370333#issuecomment-2568238763
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dotnet/runtime/commit/043ae8c50dbe1c7377cf5ad436c5ac1c226aef79

Can probably just `fetchpatch` it directly, but if not then it should be easy to manually backport.

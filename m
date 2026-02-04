From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_8.vmr.x86_64-darwin
Date: Wed, 04 Feb 2026 14:28:27 +0000
Message-ID: <294088.c3847789802@nixpkgs.nixlore.dev>
In-Reply-To: <294088@nixpkgs.nixlore.dev>
References: <294088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294088#issuecomment-3847789802
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-darwin builds being unavailable in the binary cache on master/unstable may have been caused by a transient build failure, which succeeded after a restart.  Lets leave this issue to track the rosetta problem.  Please @ me on a new issue if you have other trouble with the dotnet packages.

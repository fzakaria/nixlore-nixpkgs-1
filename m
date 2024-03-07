From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_8.vmr.x86_64-darwin
Date: Thu, 07 Mar 2024 18:58:10 +0000
Message-ID: <294088.c1984224590@nixpkgs.nixlore.dev>
In-Reply-To: <294088@nixpkgs.nixlore.dev>
References: <294088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294088#issuecomment-1984224590
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just not sure if it needs 8 hours, or 48 hours, and I was hoping to avoid increasing it well beyond what's necessary.

I have no reason to believe this one will hang.  I suspect it's just extremely slow when running x86_64 on an aarch64 machine...

I'm going to try to build it on the darwin community builder in order to get a rough estimate.

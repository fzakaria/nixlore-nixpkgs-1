From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_8.vmr.x86_64-darwin
Date: Thu, 07 Mar 2024 18:49:59 +0000
Message-ID: <294088.c1984210783@nixpkgs.nixlore.dev>
In-Reply-To: <294088@nixpkgs.nixlore.dev>
References: <294088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294088#issuecomment-1984210783
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't actually expect any of the builds to actually hang up (they don't hang up locally). Just doubling the timeouts would not cause harm, or at least it's would be comparable to the loss in the status quo in which we are still running the build until its timeout and not getting a built package uploaded to the cache.

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsigsegv
Date: Mon, 20 Jan 2025 15:24:21 +0000
Message-ID: <327716.c2602699808@nixpkgs.nixlore.dev>
In-Reply-To: <327716@nixpkgs.nixlore.dev>
References: <327716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327716#issuecomment-2602699808
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `dotnetCorePackages.dotnet_8.vmr` is deadlocking during build due to a rosetta issue (https://github.com/dotnet/runtime/issues/76356).

> Ideally we’d pin this job to the one remaining bare‐metal Hydra x86_64-darwin builder

This would probably help with it as well.

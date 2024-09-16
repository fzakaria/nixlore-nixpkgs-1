From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: 9.0.0-preview.7 -> 9.0.0-rc.1
Date: Mon, 16 Sep 2024 15:29:01 +0000
Message-ID: <342299.c2353243927@nixpkgs.nixlore.dev>
In-Reply-To: <342299@nixpkgs.nixlore.dev>
References: <342299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342299#issuecomment-2353243927
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- dotnetCorePackages.aspnetcore_9_0
- dotnetCorePackages.dotnet_9.aspnetcore
- dotnetCorePackages.dotnet_9.runtime
- dotnetCorePackages.dotnet_9.sdk
- dotnetCorePackages.dotnet_9.sdk.artifacts
- dotnetCorePackages.dotnet_9.sdk.packages
- dotnetCorePackages.dotnet_9.vmr
- dotnetCorePackages.runtime_9_0
- dotnetCorePackages.sdk_9_0
- roslyn-ls

*note: roslyn-ls fails to build in the sandbox (https://github.com/NixOS/nix/issues/4119).  everything else works

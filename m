From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.patchNupkgs: fix patchelf usage
Date: Tue, 03 Dec 2024 13:37:09 +0000
Message-ID: <361450.c2514579617@nixpkgs.nixlore.dev>
In-Reply-To: <361450@nixpkgs.nixlore.dev>
References: <361450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361450#issuecomment-2514579617
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood another thing I was considering is why we don't use `autoPatchelfHook` on the nuget packages instead of manually messing with their rpaths, there could be binaries there that also depend on other libraries and currently there's no way to solve that unless if we patch the actual program that's depending on those packages, which is a solution but I don't know if ideal.

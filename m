From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet: february 2025 releases
Date: Wed, 12 Feb 2025 18:05:58 +0000
Message-ID: <381484.c2654482768@nixpkgs.nixlore.dev>
In-Reply-To: <381484@nixpkgs.nixlore.dev>
References: <381484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381484#issuecomment-2654482768
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That was done for sdk 8 because we had already rolled out newer versions. For 9 we could keep `dotnet-sdk_9` etc pointing to the source-built version and let people use `9_0_2xx` or `9_0-bin` if they prefer.

The standard in nixpkgs is for unsuffixed packages to point to the latest version, and since `9_0` has no minor version, I'd expect it to point to the latest version band.

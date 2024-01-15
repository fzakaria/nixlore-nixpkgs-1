From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Mon, 15 Jan 2024 01:40:31 +0000
Message-ID: <276050.c1891172241@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1891172241
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> Sounds good to me - this would let us maintain Apple Silicon support as well.
> 
> That environment variable name is a little vague though - maybe something like `NIX_FLUTTER_ARTIFACT_BUILD_PLATFORM`? Or maybe something less lengthy, names are hard 😶

I kept `NIX_FLUTTER_HOST_PLATFORM` and `NIX_FLUTTER_OPERATING_SYSTEM` as they are because I want them to tell exactly what they do in flutter_tools:

 `NIX_FLUTTER_HOST_PLATFORM` = changes hostPlatform variable
 `NIX_FLUTTER_OPERATING_SYSTEM` = changes operatingSystem variable

and we have 2 variables that control the artifact platform, can't name them both `NIX_FLUTTER_ARTIFACT_BUILD_PLATFORM`

From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ChroMapper
Date: Thu, 07 Nov 2024 07:02:24 +0000
Message-ID: <350513.c2461467872@nixpkgs.nixlore.dev>
In-Reply-To: <350513@nixpkgs.nixlore.dev>
References: <350513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350513#issuecomment-2461467872
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After investigating, it has been determined that building this package on NixOS is not feasible due to Unity's lack of support for Linux Mono builds in version 2021.3.45f1. The project requires Mono to avoid compatibility issues with Harmony patches, but Unity currently only supports IL2CPP for Linux, which does not meet upstream's [build requirements](https://github.com/Caeden117/ChroMapper/blob/master/BUILD.md).

Closing this issue as the required build configuration cannot be supported on NixOS at this time.

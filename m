From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Tue, 23 Apr 2024 14:47:57 +0000
Message-ID: <305920.c2072546905@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2072546905
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. `rocblas` is broken on master. It's fixed in [rocmPackages: extend ISA compatibility #298388](https://github.com/NixOS/nixpkgs/pull/298388), but I'm not sure when [rocmPackages: extend ISA compatibility #298388](https://github.com/NixOS/nixpkgs/pull/298388) will get merged. So I'm considering split out the `rocblas` fix into a separate PR that we can merge first.

I would be in favor of merging that PR as is. They make ROCm work for more users and realistically they will not see more testing with real hardware, unless we merge them at some point. @ulrikstrid do you have time to take a look as well, and would you be willing to merge those changes if they look good to you? If you are busy or want another opinion, I can ask on Discourse or Matrix.
 
> 2. `cmake` update broke HIP [Build failure: rocmPackages, rocmPackages_5 #305641](https://github.com/NixOS/nixpkgs/issues/305641). I have a fix for this that I'll send for review soon.

Please ping me when this is ready, and I'll take a look as soon as I can.

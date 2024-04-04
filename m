From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 04 Apr 2024 21:44:26 +0000
Message-ID: <301416.c2038287031@nixpkgs.nixlore.dev>
In-Reply-To: <301416@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#issuecomment-2038287031
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I suggest that we leave the file moves (`setupCudaHook` -> `setupCuda`, `markFor...Hook` -> `markFor...`) for a separate PR, so that the current one can be reviewed properly
- I suggest that `logFromSetupHook` be wrapped into a `makeSetupHook` and moved to `pkgs/by-name`

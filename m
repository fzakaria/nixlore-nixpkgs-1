From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages, R: R 4.3.3 -> 4.4.1 and bump rPackages
Date: Mon, 27 May 2024 09:18:13 +0000
Message-ID: <315015.c2133040511@nixpkgs.nixlore.dev>
In-Reply-To: <315015@nixpkgs.nixlore.dev>
References: <315015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315015#issuecomment-2133040511
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `jasp-desktop` I guess we could just do
```
env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
```
I think it's fine to include it in this PR.

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-XT: 1.2.3 -> 1.3.1
Date: Tue, 05 Mar 2024 19:53:36 +0000
Message-ID: <286967.rc1513410402@nixpkgs.nixlore.dev>
In-Reply-To: <286967.patch.eb092f162606@nixpkgs.nixlore.dev>
References: <286967@nixpkgs.nixlore.dev> <286967.patch.eb092f162606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286967#discussion_r1513410402
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge-XT/default.nix b/pkgs/applications/audio/surge-XT/default.nix
> @@ -14,41 +15,23 @@
> [...]
>      owner = "surge-synthesizer";
>      repo = "surge";
>      rev = "release_xt_${version}";
> +    branchName = "release-xt/${version}";
>      fetchSubmodules = true;
> -    sha256 = "sha256-DGzdzoCjMGEDltEwlPvLk2tyMVRH1Ql2Iq1ypogw/m0=";
> +    leaveDotGit = true;
> +    sha256 = "sha256-q6qs/OhIakF+Gc8Da3pnfkUGYDUoJbvee0o8dfrRI2U=";

```suggestion
    hash = "sha256-q6qs/OhIakF+Gc8Da3pnfkUGYDUoJbvee0o8dfrRI2U=";
```

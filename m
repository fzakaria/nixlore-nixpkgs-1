From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: 0-unstable-2020-11-26 -> 1.4.2
Date: Wed, 20 Nov 2024 21:42:06 +0000
Message-ID: <352617.rc1851018101@nixpkgs.nixlore.dev>
In-Reply-To: <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
References: <352617@nixpkgs.nixlore.dev> <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352617#discussion_r1851018101
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -1,75 +1,63 @@
> [...]
>  
> -  patches = [
> -    # Remove outdated (pre-64bit) checks that would fail on modern platforms
> -    # (see description in patch file)
> -    ./0001-Remove-coherency-checks.patch
> -  ];
> -
>    preBuild = "cd projects";

Let's format this hook properly while we're at it

```suggestion
  preBuild = ''
    cd projects
  '';
```

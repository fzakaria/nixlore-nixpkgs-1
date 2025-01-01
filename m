From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Wed, 01 Jan 2025 16:30:22 +0000
Message-ID: <368427.c2567070600@nixpkgs.nixlore.dev>
In-Reply-To: <368427@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#issuecomment-2567070600
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got the same seemingly never finishing fetcher output as https://github.com/NixOS/nixpkgs/pull/368427#issuecomment-2564398506

```
Grayjay.Desktop> Cloning into '/nix/store/ljmnynh86lay51kg3y1wkq5x4zg2nzar-Grayjay.Desktop/JustCef'...
Grayjay.Desktop> remote: Enumerating objects: 575, done.        
Grayjay.Desktop> remote: Counting objects: 100% (575/575), done.        
Grayjay.Desktop> remote: Compressing objects: 100% (482/482), done.        
Grayjay.Desktop> remote: Total 575 (delta 8), reused 549 (delta 8), pack-reused 0 (from 0)        
Grayjay.Desktop> Receiving objects: 100% (575/575), 355.42 KiB | 677.00 KiB/s, done.
Grayjay.Desktop> Resolving deltas: 100% (8/8), done.
Grayjay.Desktop> Submodule path 'FUTO.MDNS': checked out '3c7ccbd2df32d454d7b06a0933d1944e9fbc48fa'
Grayjay.Desktop> Submodule path 'Grayjay.Engine': checked out '130bdd8b4a7f16cacb6785f34869890abdc16079'
Grayjay.Desktop> remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
Grayjay.Desktop> remote: Enumerating objects: 38, done.
Grayjay.Desktop> remote: Counting objects: 100% (38/38), done.
Grayjay.Desktop> remote: Compressing objects: 100% (20/20), done.
Grayjay.Desktop> remote: Total 20 (delta 15), reused 5 (delta 0), pack-reused 0 (from 0)
Grayjay.Desktop> Unpacking objects: 100% (20/20), 2.07 KiB | 68.00 KiB/s, done.
Grayjay.Desktop> From https://gitlab.futo.org/videostreaming/JustCef
Grayjay.Desktop>  * branch            56f844fee7b8d26becbf94d4701e40ba7cd280d5 -> FETCH_HEAD
Grayjay.Desktop> https://git-lfs.github.com/spec/v1 is not a valid attribute name: prebuilt/.gitattributes:1
Grayjay.Desktop> sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
Grayjay.Desktop> https://git-lfs.github.com/spec/v1 is not a valid attribute name: prebuilt/.gitattributes:1
Grayjay.Desktop> sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
Grayjay.Desktop> https://git-lfs.github.com/spec/v1 is not a valid attribute name: prebuilt/.gitattributes:1
Grayjay.Desktop> sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
Grayjay.Desktop> https://git-lfs.github.com/spec/v1 is not a valid attribute name: prebuilt/.gitattributes:1
Grayjay.Desktop> sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
Grayjay.Desktop> https://git-lfs.github.com/spec/v1 is not a valid attribute name: prebuilt/.gitattributes:1
Grayjay.Desktop> sha256:c1053553fbff49e3bc136efcf3612ab3639baec7914fa407472a8e74b440ff4d is not a valid attribute name: prebuilt/.gitattributes:2
Grayjay.Desktop> Submodule path 'JustCef': checked out '56f844fee7b8d26becbf94d4701e40ba7cd280d5'
Grayjay.Desktop> removing `.git'...
grayjay-frontend-npm-deps> building '/nix/store/slsi3yb3b3914cpixdx33j3660rxh5r2-grayjay-frontend-npm-deps.drv'
```

But surprisingly after an hour it finishes

![2025-01-01_17-29](https://github.com/user-attachments/assets/a1dc8074-f586-4b47-92b6-87d6ec1d2d93)

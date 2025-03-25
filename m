From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: android-studio-full
Date: Tue, 25 Mar 2025 20:42:41 +0000
Message-ID: <360247.c2752486005@nixpkgs.nixlore.dev>
In-Reply-To: <360247@nixpkgs.nixlore.dev>
References: <360247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360247#issuecomment-2752486005
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case I'm getting the following error message:
```
error: hash mismatch in fixed-output derivation '/nix/store/s5qclibxhm09wy59cdin6rd7nnc5zg4j-arm64-v8a-29_r13.zip.drv':
        likely URL: https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-29_r13.zip
         specified: sha1-XvSIjOR6JKnpbkVBj5/SbxyODxM=
            got:    sha1-+Wse5nfxvS3c/wuTSF6cZdsuYWA=
error: 1 dependencies of derivation '/nix/store/vx26j4j8wnsf5gzzxxb5l7683g8x5nid-android-sdk-system-image-29-google_apis-arm64-v8a

```

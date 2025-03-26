From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Wed, 26 Mar 2025 05:52:49 +0000
Message-ID: <379534.c2753317136@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#issuecomment-2753317136
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we are getting some hash mismatches and source 404?


```
error: hash mismatch in fixed-output derivation '/nix/store/s5qclibxhm09wy59cdin6rd7nnc5zg4j-arm64-v8a-29_r13.zip.drv':
         specified: sha1-XvSIjOR6JKnpbkVBj5/SbxyODxM=
            got:    sha1-+Wse5nfxvS3c/wuTSF6cZdsuYWA=
building '/nix/store/2k8wyibzfzva74d1ixv9ani3hgqfwsgb-arm64-v8a-31_r09-linux.zip.drv'...
```

```
arm64-v8a> trying https://dl.google.com/android/repository/sys-img/android-automotive-playstore/arm64-v8a-32_r01.zip
arm64-v8a>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
arm64-v8a>                                  Dload  Upload   Total   Spent    Left  Speed
arm64-v8a>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
arm64-v8a> curl: (22) The requested URL returned error: 404
arm64-v8a> Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries
```

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/14076273646/job/39419718618

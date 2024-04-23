From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocfft: fix build
Date: Tue, 23 Apr 2024 17:12:44 +0000
Message-ID: <305664.c2072962405@nixpkgs.nixlore.dev>
In-Reply-To: <305664@nixpkgs.nixlore.dev>
References: <305664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305664#issuecomment-2072962405
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` on this crashed my machine 😢 but it worked when I used this branch directly but would like `nixpkgs-review` to pass

You need boatloads or RAM to build ROCm, so that might be why.

Slightly over 64 GB, from what I saw, even with `--build-args="--max-jobs 4"` . You might get buy with 64 GB with that flag set to 4 or maybe a little lower and zram for ram compression.

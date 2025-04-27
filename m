From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var, remove treewide duplication"
Date: Sun, 27 Apr 2025 17:39:13 +0000
Message-ID: <389943.c2833564041@nixpkgs.nixlore.dev>
In-Reply-To: <389943@nixpkgs.nixlore.dev>
References: <389943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389943#issuecomment-2833564041
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unit test seems interesting
https://github.com/chromium/chromium/blob/c12d50d13cfe2a6ff9864a906800cb3d7f5c2000/ios/testing/earl_grey/app_launch_argument_generator_unittest.mm#L28

I haven't thought it through yet, but it's testing this exact thing.

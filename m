From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: prevent automatic Widevine DRM download
Date: Thu, 06 Jun 2024 20:32:35 +0000
Message-ID: <310209.c2153359249@nixpkgs.nixlore.dev>
In-Reply-To: <310209@nixpkgs.nixlore.dev>
References: <310209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310209#issuecomment-2153359249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I know why I thought that. At https://github.com/emilylange/nixpkgs/blob/e4f185cfaf2c6ba59d3d4d3de42f79f4b1cea978/pkgs/applications/networking/browsers/chromium/default.nix#L153-L164 the runCommand package is named like the source and I almost immediately aborted when I saw that. Sorry 😅

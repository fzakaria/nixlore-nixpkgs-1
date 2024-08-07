From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Wed, 07 Aug 2024 17:15:22 +0000
Message-ID: <332752.rc1707490807@nixpkgs.nixlore.dev>
In-Reply-To: <332752.patch.a1d5c9d11af3@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.patch.a1d5c9d11af3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1707490807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix

I am only compressing zstd files for paperless, since it already does br, gz by iteself via I think ``manage.py collectstatic`` and overwriting brotli files doesn't work because they are rrr.

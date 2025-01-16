From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeditor: 2.8.1 -> 2.8.3; iconConvtools: expand to unix platforms
Date: Thu, 16 Jan 2025 14:14:59 +0000
Message-ID: <365883.rc1918632812@nixpkgs.nixlore.dev>
In-Reply-To: <365883.rc1918519337@nixpkgs.nixlore.dev>
References: <365883@nixpkgs.nixlore.dev> <365883.rc1918519337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365883#discussion_r1918632812
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skeditor/update.sh b/pkgs/by-name/sk/skeditor/update.sh

It fails the same way on all `x86_64-linux` (Ryzen box), `aarch64-linux` (Ampere), `aarch64-darwin` (M4 mac mini) and `x86_64-darwin` (M4 mac mini with Rosetta 2).

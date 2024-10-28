From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-vaapi-driver: 2.4.1 -> 2.4.1-unstable-2024-10-27, and other enhancements
Date: Mon, 28 Oct 2024 00:03:51 +0000
Message-ID: <351663.rc1818220851@nixpkgs.nixlore.dev>
In-Reply-To: <351663.patch.00269b87c3c1@nixpkgs.nixlore.dev>
References: <351663@nixpkgs.nixlore.dev> <351663.patch.00269b87c3c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351663#discussion_r1818220851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-vaapi-driver/package.nix b/pkgs/by-name/in/intel-vaapi-driver/package.nix

we drop the usage of finalAttrs in the next commit anyway, so we can just drop the commit that added it entirely.

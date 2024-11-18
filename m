From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eapmd5pass: init at 1.5
Date: Mon, 18 Nov 2024 10:06:40 +0000
Message-ID: <298424.rc1846238463@nixpkgs.nixlore.dev>
In-Reply-To: <298424.rc1845662949@nixpkgs.nixlore.dev>
References: <298424@nixpkgs.nixlore.dev> <298424.rc1845662949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298424#discussion_r1846238463
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eapmd5pass/package.nix b/pkgs/by-name/ea/eapmd5pass/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  openssl_1_1,

You are right. Maybe it makes more sense to close this then.

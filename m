From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: init at 1.7.0
Date: Mon, 11 Nov 2024 18:44:49 +0000
Message-ID: <354645.rc1837070200@nixpkgs.nixlore.dev>
In-Reply-To: <354645.r2427940324@nixpkgs.nixlore.dev>
References: <354645@nixpkgs.nixlore.dev> <354645.r2427940324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354645#discussion_r1837070200
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpm-sequoia/sharedLibrary.patch b/pkgs/by-name/rp/rpm-sequoia/sharedLibrary.patch
> @@ -0,0 +1,22 @@
> +Do not hardcode the library extension, on darwin the extension
> +should be .cdylib

nit: `.dylib`

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ac-library: init at 1.5.1
Date: Fri, 20 Sep 2024 09:18:45 +0000
Message-ID: <338071.rc1768273680@nixpkgs.nixlore.dev>
In-Reply-To: <338071.patch.3505c3745a34@nixpkgs.nixlore.dev>
References: <338071@nixpkgs.nixlore.dev> <338071.patch.3505c3745a34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338071#discussion_r1768273680
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/ac-library/package.nix b/pkgs/by-name/ac/ac-library/package.nix
> @@ -0,0 +1,50 @@
> +{
> +  fetchFromGitHub,
> +  stdenv,
> +  lib,
> +  unzip,

unused

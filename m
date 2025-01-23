From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: patch netrc parsing bug for password-only entries
Date: Thu, 23 Jan 2025 13:31:45 +0000
Message-ID: <376126.rc1926984416@nixpkgs.nixlore.dev>
In-Reply-To: <376126.patch.2985b9a8dae9@nixpkgs.nixlore.dev>
References: <376126@nixpkgs.nixlore.dev> <376126.patch.2985b9a8dae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376126#discussion_r1926984416
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -67,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = lib.optionals (!stdenv.isDarwin) [

Is this still relevant? Can we release fixes for darwin?

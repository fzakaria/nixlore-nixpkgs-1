From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djv: fix build issue due to missing `cstdint` include
Date: Sun, 28 Jan 2024 07:07:56 +0000
Message-ID: <284364.rc1468772001@nixpkgs.nixlore.dev>
In-Reply-To: <284364.rc1468688457@nixpkgs.nixlore.dev>
References: <284364@nixpkgs.nixlore.dev> <284364.rc1468688457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284364#discussion_r1468772001
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djv/default.nix b/pkgs/applications/graphics/djv/default.nix
> @@ -111,6 +111,11 @@ stdenv.mkDerivation rec {
>    patches = [
>      # Pull fix ending upstream inclusion for gcc-12+ support:
>      #   https://github.com/darbyjohnston/DJV/pull/477
> +    (fetchpatch {

Thank you for your explanation. Leave it as is for now.

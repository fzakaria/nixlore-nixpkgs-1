From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eigenpy: run unit tests
Date: Sun, 04 May 2025 10:12:31 +0000
Message-ID: <395037.rc2072576534@nixpkgs.nixlore.dev>
In-Reply-To: <395037.rc2072083085@nixpkgs.nixlore.dev>
References: <395037@nixpkgs.nixlore.dev> <395037.rc2072083085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395037#discussion_r2072576534
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
> @@ -31,6 +31,7 @@ buildPythonPackage rec {
>  
>    cmakeFlags = [
>      "-DINSTALL_DOCUMENTATION=ON"

While here, I'm also fixing `Fontconfig error: No writable cache directories`

From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.openai: 1.40.8 -> 1.42.0
Date: Wed, 21 Aug 2024 20:17:55 +0000
Message-ID: <332797.rc1725705894@nixpkgs.nixlore.dev>
In-Reply-To: <332797.patch.b1fc96bb2b33@nixpkgs.nixlore.dev>
References: <332797@nixpkgs.nixlore.dev> <332797.patch.b1fc96bb2b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332797#discussion_r1725705894
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -81,10 +90,7 @@ buildPythonPackage rec {
>  
>    disabledTests = [
>      # Tests make network requests
> -    "test_streaming_response"
>      "test_copy_build_request"
> -
> -    # Test fails with pytest>=8

Why removing this comment?

From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textual: 0.86.1 -> 1.0.0
Date: Thu, 02 Jan 2025 08:35:22 +0000
Message-ID: <370103.rc1900642923@nixpkgs.nixlore.dev>
In-Reply-To: <370103.rc1900597002@nixpkgs.nixlore.dev>
References: <370103@nixpkgs.nixlore.dev> <370103.rc1900597002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370103#discussion_r1900642923
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -68,10 +69,16 @@ buildPythonPackage rec {
>    disabledTests = [
>      # Assertion issues
>      "test_textual_env_var"
> +    "test_cursor_page_down"
> +    "test_cursor_page_up"

I think this is related to https://github.com/Textualize/textual/issues/5327. We can link this issue and disable these tests for python3.13 until it's resolved upstream.

From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Tue, 19 Nov 2024 03:34:58 +0000
Message-ID: <356882.rc1847591756@nixpkgs.nixlore.dev>
In-Reply-To: <356882.rc1846675311@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev> <356882.rc1846675311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#discussion_r1847591756
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comicapi/default.nix b/pkgs/development/python-modules/comicapi/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  pythonRelaxDeps = [ "pycountry" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (lib.attrValues optional-dependencies);
> +
> +  disabledTests = [
> +    # AssertionError
> +    "test_copy_from_archive"

> Is the assertion an invalid pre-condition? 

Not really sure

> A known-failure that's reported upstream?

No

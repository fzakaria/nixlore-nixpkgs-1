From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-beam: 2.61.0 -> 2.62.0
Date: Mon, 03 Feb 2025 22:56:54 +0000
Message-ID: <379201.rc1940240346@nixpkgs.nixlore.dev>
In-Reply-To: <379201.r2591322731@nixpkgs.nixlore.dev>
References: <379201@nixpkgs.nixlore.dev> <379201.r2591322731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379201#discussion_r1940240346
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-beam/nodoc.patch b/pkgs/development/python-modules/apache-beam/nodoc.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -289,7 +289,7 @@ if __name__ == '__main__':
> +   generate_external_transform_wrappers()
> + 
> +   # These data files live elsewhere in the full Beam repository.
> +-  copy_tests_from_docs()
> ++  # copy_tests_from_docs()

This could be achieved with a `substituteInPlace`.

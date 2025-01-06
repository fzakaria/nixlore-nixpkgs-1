From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.craft-application: 4.6.0 -> 4.7.0
Date: Mon, 06 Jan 2025 16:39:52 +0000
Message-ID: <369246.rc1904379275@nixpkgs.nixlore.dev>
In-Reply-To: <369246.rc1904280125@nixpkgs.nixlore.dev>
References: <369246@nixpkgs.nixlore.dev> <369246.rc1904280125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369246#discussion_r1904379275
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-application/default.nix b/pkgs/development/python-modules/craft-application/default.nix
> @@ -103,6 +103,10 @@ buildPythonPackage rec {
>        "test_to_yaml_file"
>        # Tests expecting pytest-time
>        "test_monitor_builds_success"
> +      # Temporary fix until new release to support Python 3.13

We *can* do, but from what I can tell, the library functions just fine, it's just the actual test code that's broken. WDYT?

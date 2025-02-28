From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets: modernize and disable failing test
Date: Fri, 28 Feb 2025 09:13:06 +0000
Message-ID: <385592.rc1975068744@nixpkgs.nixlore.dev>
In-Reply-To: <385592.rc1975060329@nixpkgs.nixlore.dev>
References: <385592@nixpkgs.nixlore.dev> <385592.rc1975060329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385592#discussion_r1975068744
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -162,6 +162,9 @@ python3Packages.buildPythonApplication {
>      "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_import"
>      # AssertionError: assert 0 == 117
>      "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_command"
> +    # AssertionError: Image written is not /build/source/test/rsrc/abbey-similar.jpg
> +    # https://github.com/beetbox/beets/pull/5650
> +    "test_accept_similar_art"

They merged it just now.

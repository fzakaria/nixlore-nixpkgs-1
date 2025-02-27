From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets: modernize and disable failing test
Date: Thu, 27 Feb 2025 23:57:14 +0000
Message-ID: <385592.rc1974512184@nixpkgs.nixlore.dev>
In-Reply-To: <385592.rc1974014932@nixpkgs.nixlore.dev>
References: <385592@nixpkgs.nixlore.dev> <385592.rc1974014932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385592#discussion_r1974512184
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -158,6 +161,8 @@ python3Packages.buildPythonApplication {
>      "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_import"
>      # AssertionError: assert 0 == 117
>      "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_command"
> +    # AssertionError: Image written is not /build/source/test/rsrc/abbey-similar.jpg
> +    "test_accept_similar_art"

I added a link to the issue.

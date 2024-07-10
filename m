From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binwalk, diffoscope: update after Python 3.12
Date: Wed, 10 Jul 2024 14:07:44 +0000
Message-ID: <325623.rc1672347153@nixpkgs.nixlore.dev>
In-Reply-To: <325623.patch.a240aa07903e@nixpkgs.nixlore.dev>
References: <325623@nixpkgs.nixlore.dev> <325623.patch.a240aa07903e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325623#discussion_r1672347153
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/binwalk-python3.12.patch b/pkgs/tools/misc/diffoscope/binwalk-python3.12.patch
> @@ -0,0 +1,41 @@
> [...]
> +--- a/tests/comparators/test_binwalk.py
> ++++ b/tests/comparators/test_binwalk.py
> +@@ -57,7 +57,7 @@ def comparison(binwalk1, binwalk2):
> + @skip_unless_module_exists("binwalk")
> + def test_listing(comparison):
> +     differences = comparison.details
> +-    assert comparison.comments == ["comprises of 2 embedded members"]
> ++    assert comparison.comments == ["comprises of 10 embedded members"]

is this by design i.e. a number that we can rely on to continue to be 10? or might this change in the future?

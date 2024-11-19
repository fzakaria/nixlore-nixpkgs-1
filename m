From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Tue, 19 Nov 2024 03:35:11 +0000
Message-ID: <356882.rc1847591851@nixpkgs.nixlore.dev>
In-Reply-To: <356882.rc1846680965@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev> <356882.rc1846680965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#discussion_r1847591851
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-leaks/default.nix b/pkgs/development/python-modules/pytest-leaks/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  dependencies = [ pytest ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  disabledTests = [
> +    # assert 0
> +    "test_broken_faucet"

Not sure

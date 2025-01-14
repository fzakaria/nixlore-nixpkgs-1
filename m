From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 10:34:54 +0000
Message-ID: <373563.rc1914597192@nixpkgs.nixlore.dev>
In-Reply-To: <373563.rc1914593287@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.rc1914593287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914597192
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trie/default.nix b/pkgs/development/python-modules/trie/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    "test_bin_trie_update_value"
> +    "test_branch_updates"
> +  ];
> +  disabledTestPaths = [ "tests/core/test_iter.py" ];
> +
> +  pythonImportsCheck = [ "trie" ];
> +
> +  meta = with lib; {

in general, or just for the metadata?

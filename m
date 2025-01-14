From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 11:15:23 +0000
Message-ID: <373563.rc1914648005@nixpkgs.nixlore.dev>
In-Reply-To: <373563.rc1914593287@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.rc1914593287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914648005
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

```
--------- Impacted packages on 'x86_64-linux' ---------
12 packages added:
python312Packages.ckzg (init at 2.0.1) python312Packages.eth-bloom (init at 3.1.0) python312Packages.eth-tester (init at 0.12.0-beta.2) python312Packages.py-evm (init at 0.10.1-beta.2) python312Packages.pyunormalize (init at 16.0.0) python312Packages.trie (init at 3.0.1) python313Packages.ckzg (init at 2.0.1) python313Packages.eth-bloom (init at 3.1.0) python313Packages.eth-tester (init at 0.12.0-beta.2) python313Packages.py-evm (init at 0.10.1-beta.2) python313Packages.pyunormalize (init at 16.0.0) python313Packages.trie (init at 3.0.1)

3277 packages updated:
```

Probably not :D

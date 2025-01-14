From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 10:47:48 +0000
Message-ID: <373563.rc1914614549@nixpkgs.nixlore.dev>
In-Reply-To: <373563.rc1914594299@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.rc1914594299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914614549
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trie/default.nix b/pkgs/development/python-modules/trie/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  pythonImportsCheck = [ "trie" ];
> +
> +  meta = with lib; {
> +    description = "Python library which implements the Ethereum Trie structure";
> +    homepage = "https://github.com/ethereum/py-trie";
> +    license = licenses.mit;
> +    maintainers = [ ];

Well... It's not ideal to add an orphaned package from the start.

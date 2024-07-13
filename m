From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goread: init at 1.6.5
Date: Sat, 13 Jul 2024 15:54:25 +0000
Message-ID: <315903.rc1676848835@nixpkgs.nixlore.dev>
In-Reply-To: <315903.rc1621090599@nixpkgs.nixlore.dev>
References: <315903@nixpkgs.nixlore.dev> <315903.rc1621090599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315903#discussion_r1676848835
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goread/package.nix b/pkgs/by-name/go/goread/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-SRVXcdgtRpWqvO28CnUcx40nFJnG+Hd94Ezgaj5xK6A=";
> +  };
> +
> +  vendorHash = "sha256-/kxEnw8l9S7WNMcPh1x7xqiQ3L61DSn6DCIvJlyrip0=";
> +
> +  meta = with lib; {

Because https://github.com/NixOS/nixpkgs/issues/208242. Nixpkgs is not always a good standard, that's why we have to apply treewide changes from time to time.

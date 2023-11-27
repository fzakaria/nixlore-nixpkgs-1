From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: 2.3.0 -> 2.3.1b4, make `mn` start again
Date: Mon, 27 Nov 2023 05:53:44 +0000
Message-ID: <270344.rc1405645060@nixpkgs.nixlore.dev>
In-Reply-To: <270344.patch.496705197e93@nixpkgs.nixlore.dev>
References: <270344@nixpkgs.nixlore.dev> <270344.patch.496705197e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270344#discussion_r1405645060
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mininet/default.nix b/pkgs/tools/virtualization/mininet/default.nix
> @@ -9,15 +9,15 @@ let
> [...]
>    outputs = [ "out" "py" ];
>  
>    src = fetchFromGitHub {
>      owner = "mininet";
>      repo = "mininet";
>      rev = version;
> -    sha256 = "sha256-bCppmeB+zQMKTptnzhsXtl72XJXU3USo7cQgP1Z6SrY=";
> +    sha256 = "sha256-Z7Vbfu0EJ4+rCpckXrt3hgxeB9N2nnyPIXgPBnpV4uw=";

```suggestion
    hash = "sha256-Z7Vbfu0EJ4+rCpckXrt3hgxeB9N2nnyPIXgPBnpV4uw=";
```

From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pywalfox-native: init at 2.7.4
Date: Wed, 29 Nov 2023 21:58:41 +0000
Message-ID: <271023.rc1409915323@nixpkgs.nixlore.dev>
In-Reply-To: <271023.rc1409877274@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev> <271023.rc1409877274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023#discussion_r1409915323
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywalfox/default.nix b/pkgs/development/python-modules/pywalfox/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +buildPythonPackage rec {
> +    pname = "pywalfox";
> +    version = "2.7.4";
> +
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "59e73d7e27389574fb801634e03d8471f09bfe062865cad803f68c456680ed66";

Updated with the proper SRI format, thanks for the feedback again! :+1:

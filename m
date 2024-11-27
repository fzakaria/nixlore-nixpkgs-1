From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.noisereduce: init at 3.0.2
Date: Wed, 27 Nov 2024 07:25:16 +0000
Message-ID: <359500.rc1860064731@nixpkgs.nixlore.dev>
In-Reply-To: <359500.patch.df963f8a07eb@nixpkgs.nixlore.dev>
References: <359500@nixpkgs.nixlore.dev> <359500.patch.df963f8a07eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359500#discussion_r1860064731
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/noisereduce/default.nix b/pkgs/development/python-modules/noisereduce/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildPythonPackage rec {
> +
> +  pname = "noisereduce";
> +  version = "3.0.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0a532d2223986e8295ae57a8f86fb4699a477636841237ffa8c323c959bd9c0b";

SRI hashes are preferred nowadays.

```suggestion
   hash = "sha256-...";
```

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.doubles: init at 1.5.3
Date: Mon, 15 Sep 2025 06:37:24 +0000
Message-ID: <357592.rc2348007905@nixpkgs.nixlore.dev>
In-Reply-To: <357592.patch.de09dd216dd3@nixpkgs.nixlore.dev>
References: <357592@nixpkgs.nixlore.dev> <357592.patch.de09dd216dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357592#discussion_r2348007905
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doubles/default.nix b/pkgs/development/python-modules/doubles/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "test/expect_test.py"
> +    "test/class_double_test.py"
> +    "test/object_double_test.py"
> +  ];
> +
> +  pythonImportsCheck = [ "doubles" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

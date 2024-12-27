From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgpy: fix build
Date: Fri, 27 Dec 2024 08:55:31 +0000
Message-ID: <368110.rc1898372461@nixpkgs.nixlore.dev>
In-Reply-To: <368110@nixpkgs.nixlore.dev>
References: <368110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368110#discussion_r1898372461
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/standard-imghdr/default.nix b/pkgs/development/python-modules/standard-imghdr/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/youknowone/python-deadlib";
> +    platforms = lib.platforms.unix;

can be omitted, and will default to platforms supported by `buildPythonPackage`

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tinytuya: init at 0.1.51
Date: Fri, 10 May 2024 08:13:37 +0000
Message-ID: <310521.rc1596427257@nixpkgs.nixlore.dev>
In-Reply-To: <310521.patch.1497926a68bb@nixpkgs.nixlore.dev>
References: <310521@nixpkgs.nixlore.dev> <310521.patch.1497926a68bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310521#discussion_r1596427257
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinytuya/default.nix b/pkgs/development/python-modules/tinytuya/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "tinytuya";
> +  version = "1.13.2";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "jasonacox";
> +    repo = "${pname}";

```suggestion
    repo = "tinytuya";
```

I think that there is still no general consents about this but inside the Python eco-system usually we go the route with `repo = "repo-name";`

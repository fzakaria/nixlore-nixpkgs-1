From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: Add support for Yoto custom component
Date: Tue, 31 Dec 2024 14:35:14 +0000
Message-ID: <368833.rc1900141241@nixpkgs.nixlore.dev>
In-Reply-To: <368833.patch.4efb59aa6e42@nixpkgs.nixlore.dev>
References: <368833@nixpkgs.nixlore.dev> <368833.patch.4efb59aa6e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368833#discussion_r1900141241
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yoto-api/default.nix b/pkgs/development/python-modules/yoto-api/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  requests,
> +  paho-mqtt,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "yoto-api";
> +  version = "1.24.2";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```

Uses the pep517 builder instead.

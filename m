From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.temporalio: init at v1.10.0
Date: Thu, 27 Feb 2025 23:58:01 +0000
Message-ID: <385461.rc1974513261@nixpkgs.nixlore.dev>
In-Reply-To: <385461.patch.503b009d5530@nixpkgs.nixlore.dev>
References: <385461@nixpkgs.nixlore.dev> <385461.patch.503b009d5530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385461#discussion_r1974513261
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "temporalio";
> +    repo = "sdk-python";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = version;
```

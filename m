From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.temporalio: init at 1.11.0
Date: Wed, 06 Nov 2024 10:34:31 +0000
Message-ID: <353720.rc1830772439@nixpkgs.nixlore.dev>
In-Reply-To: <353720.patch.74f7060a723b@nixpkgs.nixlore.dev>
References: <353720@nixpkgs.nixlore.dev> <353720.patch.74f7060a723b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353720#discussion_r1830772439
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "temporalio";
> +    repo = "sdk-python";
> +    rev = "1.8.0";

```suggestion
    rev = "refs/tags/${version}";
```

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.planetary-computer: init at 1.0.0
Date: Wed, 19 Feb 2025 15:11:25 +0000
Message-ID: <383347.rc1961865664@nixpkgs.nixlore.dev>
In-Reply-To: <383347.patch.28e6f92d20a9@nixpkgs.nixlore.dev>
References: <383347@nixpkgs.nixlore.dev> <383347.patch.28e6f92d20a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383347#discussion_r1961865664
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/planetary-computer/default.nix b/pkgs/development/python-modules/planetary-computer/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  pythonImportsCheck = [
> +    "planetary_computer"
> +  ];
> +
> +  meta = {
> +    description = "Planetary Computer SDK for Python";
> +    homepage = "https://github.com/microsoft/planetary-computer-sdk-for-python";
> +    changelog = "https://github.com/microsoft/planetary-computer-sdk-for-python/blob/${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/microsoft/planetary-computer-sdk-for-python/blob/v${version}/CHANGELOG.md";
```

From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-network: init at 0.33.0
Date: Tue, 20 Aug 2024 19:33:20 +0000
Message-ID: <336136.rc1723882928@nixpkgs.nixlore.dev>
In-Reply-To: <336136.patch.df2e781e36e8@nixpkgs.nixlore.dev>
References: <336136@nixpkgs.nixlore.dev> <336136.patch.df2e781e36e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336136#discussion_r1723882928
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-network/default.nix b/pkgs/development/python-modules/scikit-network/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  pythonImportscheck = [ "sknetwork" ];
> +
> +  meta = with lib; {
> +    description = "Free software library in Python for machine learning on graphs";
> +    changelog = "https://pypi.org/project/scikit-network/${version}/";
> +    homepage = "https://scikit-network.readthedocs.io";
> +    license = licenses.bsd;

Invalid license, based on their [LICENSE](https://github.com/sknetwork-team/scikit-network/blob/master/LICENSE) file it should be the [BSD 3-Clause](https://opensource.org/license/BSD-3-clause) license.

```suggestion
    license = licenses.bsd3;
```

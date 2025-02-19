From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] h5glance: init at 0.9
Date: Wed, 19 Feb 2025 15:07:18 +0000
Message-ID: <383403.rc1961857599@nixpkgs.nixlore.dev>
In-Reply-To: <383403.patch.940a26d96a01@nixpkgs.nixlore.dev>
References: <383403@nixpkgs.nixlore.dev> <383403.patch.940a26d96a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383403#discussion_r1961857599
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htmlgen/default.nix b/pkgs/development/python-modules/htmlgen/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "htmlgen"
> +  ];
> +
> +  meta = {
> +    description = "Python HTML 5 Generator";
> +    homepage = "https://github.com/srittau/python-htmlgen";

```suggestion
    homepage = "https://github.com/srittau/python-htmlgen";
    changelog = "https://github.com/srittau/python-htmlgen/releases/tag/v${version}";
```

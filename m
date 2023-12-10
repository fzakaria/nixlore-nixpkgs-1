From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Sun, 10 Dec 2023 20:40:32 +0000
Message-ID: <272997.rc1421813034@nixpkgs.nixlore.dev>
In-Reply-To: <272997.patch.64365bbfced4@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.patch.64365bbfced4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1421813034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnf-plugins-core/default.nix b/pkgs/development/python-modules/dnf-plugins-core/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Core DNF Plugins";
> +    homepage = "https://github.com/rpm-software-management/dnf-plugins-core";
> +    changelog = "https://github.com/rpm-software-management/dnf-plugins-core/releases/tag/${version}";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ katexochen ];
> +    platforms = platforms.unix;

That is the default set by buildPythonPackage

```suggestion
```

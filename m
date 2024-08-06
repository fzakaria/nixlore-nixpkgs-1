From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: support permobil component
Date: Tue, 06 Aug 2024 19:57:11 +0000
Message-ID: <332770.rc1706045599@nixpkgs.nixlore.dev>
In-Reply-To: <332770.patch.aa618d13bc52@nixpkgs.nixlore.dev>
References: <332770@nixpkgs.nixlore.dev> <332770.patch.aa618d13bc52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332770#discussion_r1706045599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypermobil/default.nix b/pkgs/development/python-modules/mypermobil/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  disabledTests = [
> +    # requires networking
> +    "test_region"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/Permobil-Software/mypermobil/releases/tag/v${version}";
> +    description = "A Python wrapper for the MyPermobil API";

```suggestion
    description = "Python wrapper for the MyPermobil API";
```

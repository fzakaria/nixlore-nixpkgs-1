From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.shimmy: init at 1.3.0, python311Packages.dm-control: init at 1.0.19, python311Packages.noxe-xunitmp: init at 0.4.1
Date: Wed, 08 May 2024 00:31:58 +0000
Message-ID: <309980.rc1593241522@nixpkgs.nixlore.dev>
In-Reply-To: <309980.patch.7c347711216a@nixpkgs.nixlore.dev>
References: <309980@nixpkgs.nixlore.dev> <309980.patch.7c347711216a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309980#discussion_r1593241522
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose-xunitmp/default.nix b/pkgs/development/python-modules/nose-xunitmp/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "nose_xunitmp"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Xunit output when running multiprocess tests using nose";
> +    homepage = "https://pypi.org/project/nose_xunitmp/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ GaetanLepage ];

```suggestion
  meta = {
    description = "Xunit output when running multiprocess tests using nose";
    homepage = "https://pypi.org/project/nose_xunitmp/";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ GaetanLepage ];
```

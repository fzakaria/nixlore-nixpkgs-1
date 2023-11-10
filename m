From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmo-rtl-sdr: init at 2.0.1
Date: Fri, 10 Nov 2023 05:52:35 +0000
Message-ID: <266592.rc1388939630@nixpkgs.nixlore.dev>
In-Reply-To: <266592@nixpkgs.nixlore.dev>
References: <266592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266592#discussion_r1388939630
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34533,6 +34533,8 @@ with pkgs;
>  
>    osmo = callPackage ../applications/office/osmo { };
>  
> +  osmo-rtl-sdr = callPackage ../applications/radio/osmo-rtl-sdr { };

```suggestion
```

The package should be under the `pkgs/by-name/so/some-package/package.nix` hierarchy if possible. (This is the preferred way of adding new packages when possible)

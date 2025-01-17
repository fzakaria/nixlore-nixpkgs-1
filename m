From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.podgen: init at 1.1.0
Date: Fri, 17 Jan 2025 14:47:13 +0000
Message-ID: <371959.rc1920301325@nixpkgs.nixlore.dev>
In-Reply-To: <371959.patch.1f95d5851082@nixpkgs.nixlore.dev>
References: <371959@nixpkgs.nixlore.dev> <371959.patch.1f95d5851082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371959#discussion_r1920301325
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/podgen/default.nix b/pkgs/development/python-modules/podgen/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  python-dateutil,
> +  lxml,
> +  future,
> +  tinytag,
> +  requests,
> +  setuptools,
> +  dateutils,
> +  pytz,

```suggestion
  setuptools,
  dateutils,
  future,
  lxml,
  python-dateutil,
  pytz,
  requests,
  tinytag,
```
Not a blocker, but keep in mind that inputs should be listed here in order of apparition.

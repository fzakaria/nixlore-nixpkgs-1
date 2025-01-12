From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.netbox-floorplan-plugin: init at 0.6.0
Date: Sun, 12 Jan 2025 16:15:16 +0000
Message-ID: <367107.rc1912485094@nixpkgs.nixlore.dev>
In-Reply-To: <367107.patch.c3723a32318a@nixpkgs.nixlore.dev>
References: <367107@nixpkgs.nixlore.dev> <367107.patch.c3723a32318a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367107#discussion_r1912485094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix b/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "netbox-floorplan-plugin";
> +  version = "0.6.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "netbox-community";
> +    repo = "netbox-floorplan-plugin";
> +    rev = version;

```suggestion
    tag = version;
```

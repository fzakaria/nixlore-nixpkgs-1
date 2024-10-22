From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Tue, 22 Oct 2024 23:25:06 +0000
Message-ID: <331750.rc1811558201@nixpkgs.nixlore.dev>
In-Reply-To: <331750.patch.c0e16ebce519@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev> <331750.patch.c0e16ebce519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#discussion_r1811558201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_1/package.nix b/pkgs/by-name/ne/netbox_4_1/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  pname = "netbox";
> +  version = "4.1.3";
> +
> +  format = "other";
> +
> +  src = fetchFromGitHub {
> +    owner = "netbox-community";
> +    repo = pname;

```suggestion
    repo = "netbox";
```

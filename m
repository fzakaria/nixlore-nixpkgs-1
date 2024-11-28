From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 28 Nov 2024 22:15:22 +0000
Message-ID: <341095.rc1862723181@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.294ee03f314b@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.294ee03f314b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1862723181
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  protobuf,
> +  cachetools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "steam";
> +  version = "1.4.4";
> +  pyproject = true;

```suggestion
  pyproject = false;
```

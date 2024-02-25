From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-search: init at 0.3.1
Date: Sun, 25 Feb 2024 17:32:24 +0000
Message-ID: <291391.rc1501864250@nixpkgs.nixlore.dev>
In-Reply-To: <291391.patch.f7cf27ea847a@nixpkgs.nixlore.dev>
References: <291391@nixpkgs.nixlore.dev> <291391.patch.f7cf27ea847a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291391#discussion_r1501864250
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-search/package.nix b/pkgs/by-name/js/json-search/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib
> +  , stdenv
> +  , fetchFromGitHub
> +  , json_c
> +  , pkg-config
> +}:

What uglification was this?

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, json_c
, pkg-config
}:
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quill-log init at 6.0.0
Date: Wed, 05 Jun 2024 14:46:48 +0000
Message-ID: <316404.rc1627932048@nixpkgs.nixlore.dev>
In-Reply-To: <316404.patch.ea7a455700ab@nixpkgs.nixlore.dev>
References: <316404@nixpkgs.nixlore.dev> <316404.patch.ea7a455700ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316404#discussion_r1627932048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quill-log/package.nix b/pkgs/by-name/qu/quill-log/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "quill-log";
> +  version = "4.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "odygrd";
> +    repo = "quill";
> +    rev = version;
> +    sha256 = "c97bf3bfac6dfb7ed77fa08d945a490e302ba07e405539fda61985b39750cb29";

```suggestion
    hash = "sha256-yXvzv6xt+37Xf6CNlFpJDjAroH5AVTn9phmFs5dQyyk=";
```
same hash, just different format

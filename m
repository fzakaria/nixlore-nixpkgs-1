From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysmenu: init at unstable-2024-06-13
Date: Mon, 17 Jun 2024 00:06:01 +0000
Message-ID: <320387.rc1642018903@nixpkgs.nixlore.dev>
In-Reply-To: <320387.patch.5a2f8d17cf51@nixpkgs.nixlore.dev>
References: <320387@nixpkgs.nixlore.dev> <320387.patch.5a2f8d17cf51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320387#discussion_r1642018903
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysmenu/package.nix b/pkgs/by-name/sy/sysmenu/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "sysmenu";
> +  version = "unstable-13-06-2024";
> +
> +  src = fetchFromGitHub {
> +    owner = "System64fumo";
> +    repo = "sysmenu";
> +    rev = "0b891e5d27f286b867d4a0984ee284a3456de851";
> +    sha256 = "sha256-zI6dmS+ZqcGrG/joWouqrMNQfTRflP677kYJLJEWTBc=";

`hash` is preferred over sha256 for new packages
```suggestion
    hash = "sha256-zI6dmS+ZqcGrG/joWouqrMNQfTRflP677kYJLJEWTBc=";
```

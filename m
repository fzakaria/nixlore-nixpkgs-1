From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aclpubcheck: init at 0.1-unstable-2026-09-11
Date: Mon, 28 Sep 2026 11:20:45 +0000
Message-ID: <421305.rc4121533071@nixpkgs.nixlore.dev>
In-Reply-To: <421305.patch.06f793578812@nixpkgs.nixlore.dev>
References: <421305@nixpkgs.nixlore.dev> <421305.patch.06f793578812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421305#discussion_r4121533071
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/aclpubcheck/package.nix b/pkgs/by-name/ac/aclpubcheck/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  python3Packages,
> +  fetchFromGitHub,
> +  callPackage,
> +}:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "aclpubcheck";
> +  version = "0.2.0-unstable-2026-09-11";

I think you should use the version from setup.py

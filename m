From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smpmgr: init at 0.11.0, python312Packages.smpclient: init at 4.4.2, python312Packages.smp: init at 3.3.1
Date: Tue, 11 Mar 2025 23:25:04 +0000
Message-ID: <389115.rc1990283816@nixpkgs.nixlore.dev>
In-Reply-To: <389115.patch.81c4342563fe@nixpkgs.nixlore.dev>
References: <389115@nixpkgs.nixlore.dev> <389115.patch.81c4342563fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389115#discussion_r1990283816
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smp/default.nix b/pkgs/development/python-modules/smp/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "smp";
> +  version = "3.3.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "JPHutchins";
> +    repo = "smp";
> +    rev = version;

rev -> tag

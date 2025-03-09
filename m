From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uv-sort: init at 0.5.0
Date: Sun, 09 Mar 2025 14:01:04 +0000
Message-ID: <388382.rc1986331073@nixpkgs.nixlore.dev>
In-Reply-To: <388382.rc1986329715@nixpkgs.nixlore.dev>
References: <388382@nixpkgs.nixlore.dev> <388382.rc1986329715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388382#discussion_r1986331073
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv-sort/package.nix b/pkgs/by-name/uv/uv-sort/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "0.5.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "uv_sort";
> +    inherit version;
> +    hash = "sha256-qCShDuKBFS4omcsntZ1wzRtAKTbp8CfTw0IIAgxBvcE=";
> +  };

My comment [here](https://github.com/NixOS/nixpkgs/pull/388382#issuecomment-2708857805) shows that a build from GitHub does not work. I suppose @aaronjheng should document the error in a comment, unless Gaetan happens to fix it first.

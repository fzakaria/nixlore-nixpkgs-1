From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kuzu, python3Packages.kuzu: init at 0.9.0
Date: Thu, 03 Apr 2025 17:25:58 +0000
Message-ID: <386879.rc2027453456@nixpkgs.nixlore.dev>
In-Reply-To: <386879.patch.87620ad58a64@nixpkgs.nixlore.dev>
References: <386879@nixpkgs.nixlore.dev> <386879.patch.87620ad58a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386879#discussion_r2027453456
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kuzu/default.nix b/pkgs/development/python-modules/kuzu/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [ "kuzu" ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for Kuzu, an embeddable property graph database management system";
> +    homepage = "https://kuzudb.com/";
> +    license = lib.licenses.mit;
> +    maintainers = with maintainers; [ sdht0 ];

Ah thanks. Copy paste leftover.

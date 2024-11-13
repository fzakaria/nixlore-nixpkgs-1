From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: init at 3.38.0
Date: Wed, 13 Nov 2024 06:29:30 +0000
Message-ID: <348717.rc1839539650@nixpkgs.nixlore.dev>
In-Reply-To: <348717.rc1802598827@nixpkgs.nixlore.dev>
References: <348717@nixpkgs.nixlore.dev> <348717.rc1802598827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348717#discussion_r1839539650
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    };
> +  };
> +
> +  meta = {
> +    description = "File list/WebDAV program that supports multiple storages";
> +    homepage = "https://github.com/alist-org/alist";
> +    changelog = "https://github.com/alist-org/alist/releases/tag/v${version}";
> +    license = lib.licenses.agpl3Plus;

It seems the license of `web` is MIT: https://github.com/AlistGo/alist-web/blob/590eb0692cd8eaf2247798fc3ad42b818f6b7214/package.json#L35.

About `agpl3Plue` and `agpl3Only`, I think it is fine to merge this PR as is and update it if needed in the future.

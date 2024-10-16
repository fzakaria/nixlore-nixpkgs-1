From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: init at 3.38.0
Date: Wed, 16 Oct 2024 08:23:27 +0000
Message-ID: <348717.rc1802598827@nixpkgs.nixlore.dev>
In-Reply-To: <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
References: <348717@nixpkgs.nixlore.dev> <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348717#discussion_r1802598827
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

I do not find any license notices specifying `agpl3Plus` or `agpl3Only`.  It is a common problem for projects hosted on Github.  Please contract upstream which license is used.

https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206#how-to-determine-license-3

https://www.gnu.org/licenses/identify-licenses-clearly.html

---

In addition, the license of `web` is unclear.  Please contract upstream.

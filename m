From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Tue, 09 Apr 2024 12:41:12 +0000
Message-ID: <279011.rc1557567164@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.0e639f2cc077@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.0e639f2cc077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1557567164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    description = "A shared agenda for local communities, running on nodejs.";
> +    homepage = "https://gancio.org/";
> +    changelog = "https://framagit.org/les/gancio/-/raw/v${version}/CHANGELOG.md?ref_type=tags";
> +    license = licenses.agpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ jbgi ];
> +  };
> +})

```suggestion
}
```

From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pg-semver: init at 0.40.0
Date: Tue, 10 Sep 2024 13:46:00 +0000
Message-ID: <341014.rc1752011946@nixpkgs.nixlore.dev>
In-Reply-To: <341014.patch.60533972eca4@nixpkgs.nixlore.dev>
References: <341014@nixpkgs.nixlore.dev> <341014.patch.60533972eca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341014#discussion_r1752011946
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg-semver.nix b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
> @@ -0,0 +1,36 @@
> [...]
> +    homepage = "https://github.com/theory/pg-semver";
> +    changelog = "https://github.com/theory/pg-semver/blob/main/Changes";
> +    maintainers = with maintainers; [ grgi ];
> +    platforms = postgresql.meta.platforms;
> +    license = licenses.postgresql;
> +    broken = versionOlder postgresql.version "9";
> +  };
> +}

```suggestion
})
```

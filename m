From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-passbolt-cli: init at 0.3.1
Date: Wed, 17 Apr 2024 17:28:55 +0000
Message-ID: <304480.rc1569208369@nixpkgs.nixlore.dev>
In-Reply-To: <304480.patch.286e12521862@nixpkgs.nixlore.dev>
References: <304480@nixpkgs.nixlore.dev> <304480.patch.286e12521862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304480#discussion_r1569208369
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-passbolt-cli/package.nix b/pkgs/by-name/go/go-passbolt-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  ldflags = [
> +    "-X=main.version=${version}"
> +    "-X=main.commit=${src.rev}"
> +    "-X=main.date=1970-01-01T00:00:00Z"
> +  ];
> +
> +  doCheck = false;

```suggestion
  doCheck = false;
```

Please add explanation comment here, such as `# requiring network access`

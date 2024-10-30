From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unclog: init at 0.7.3
Date: Wed, 30 Oct 2024 18:39:29 +0000
Message-ID: <349227.rc1823198803@nixpkgs.nixlore.dev>
In-Reply-To: <349227.patch.856308c3ba8f@nixpkgs.nixlore.dev>
References: <349227@nixpkgs.nixlore.dev> <349227.patch.856308c3ba8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349227#discussion_r1823198803
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unclog/package.nix b/pkgs/by-name/un/unclog/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "informalsystems";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-gF16ay0qbSVR038fm8fQZPFfVPajlTI8VdwM+gfMJP4=";
> +  };
> +
> +  cargoHash = "sha256-ga1jCJiEzlsRMXijdrM25JI4DI1SQAGYKdTA3AHv52c=";
> +

```suggestion
  nativeBuildInputs = [ pkg-config ];
```

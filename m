From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librarian-puppet-go: remove
Date: Mon, 10 Jun 2024 13:43:11 +0000
Message-ID: <318787.rc1633277634@nixpkgs.nixlore.dev>
In-Reply-To: <318787@nixpkgs.nixlore.dev>
References: <318787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318787#discussion_r1633277634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librarian-puppet-go/package.nix b/pkgs/by-name/li/librarian-puppet-go/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    })
> +  ];
> +
> +  # Tests try to execute Git and would need path patching.
> +  doCheck = false;
> +
> +  meta = {
> +    description = "simple command to clone modules and to checkout based on Puppetfile";

```suggestion
    description = "Simple command to clone modules and to checkout based on Puppetfile";
```

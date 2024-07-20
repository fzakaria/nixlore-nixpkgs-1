From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.json2html: init at 1.3.0
Date: Sat, 20 Jul 2024 21:47:48 +0000
Message-ID: <328745.rc1685540911@nixpkgs.nixlore.dev>
In-Reply-To: <328745.patch.abe3bede121a@nixpkgs.nixlore.dev>
References: <328745@nixpkgs.nixlore.dev> <328745.patch.abe3bede121a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328745#discussion_r1685540911
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json2html/default.nix b/pkgs/development/python-modules/json2html/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "json2html";
> +    rev = "v${version}";
> +    hash = "sha256-r8kAQc6Lc1l2WfUNYnazkdpRLcI5Oz/xqK/I9I7DzEk=";
> +  };
> +
> +  build-systems = [ setuptools ];
> +
> +  dependencies = [ coverage ];

```suggestion
```
What happens if you remove this?
Test coverage doesn't seem meaningful here.

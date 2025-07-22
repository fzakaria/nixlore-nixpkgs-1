From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nireports: init at 23.2.1
Date: Tue, 22 Jul 2025 21:29:12 +0000
Message-ID: <317618.rc2223864870@nixpkgs.nixlore.dev>
In-Reply-To: <317618.patch.959c312ad07a@nixpkgs.nixlore.dev>
References: <317618@nixpkgs.nixlore.dev> <317618.patch.959c312ad07a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317618#discussion_r2223864870
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nireports/default.nix b/pkgs/development/python-modules/nireports/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    matplotlib
> +    pytestCheckHook
> +    pytest-xdist
> +  ];
> +
> +  pytestFlagsArray = [ "nireports" ];

```suggestion
  enabledTestPaths = [ "nireports" ];
```

BTW, the relevant attribute to specify extra pytest command-line arguments is `pytestFlags`.

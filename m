From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filterpath: init at 1.0.1
Date: Tue, 21 May 2024 13:18:37 +0000
Message-ID: <311898.rc1608321746@nixpkgs.nixlore.dev>
In-Reply-To: <311898.patch.e37e42f5b645@nixpkgs.nixlore.dev>
References: <311898@nixpkgs.nixlore.dev> <311898.patch.e37e42f5b645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311898#discussion_r1608321746
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filterpath/package.nix b/pkgs/by-name/fi/filterpath/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  makeFlags = [
> +    "CC=cc"
> +    "PREFIX=${placeholder "out"}/bin"
> +  ];
> +
> +  passthru.tests.version = testers.testVersion {

```
error: builder for '/nix/store/1jy04w90k352pgv265hzal31jx6hhdlj-filterpath-test-version.drv' failed with exit code 1;
       last 3 log lines:
       > Version string '1.0.1' not found!
       > The output was:
       >
```

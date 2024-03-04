From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mdbook-tools: init at 0.1.2
Date: Mon, 04 Mar 2024 10:58:14 +0000
Message-ID: <287219.rc1510975812@nixpkgs.nixlore.dev>
In-Reply-To: <287219.r1914012469@nixpkgs.nixlore.dev>
References: <287219@nixpkgs.nixlore.dev> <287219.r1914012469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287219#discussion_r1510975812
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-tools/package.nix b/pkgs/by-name/md/mdbook-tools/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-AQShxdXViRS7em9afIpxsS/pCrpXyT72p5K02sWicyw=";
> +  };
> +
> +  cargoSha256 = "sha256-fyFQXMmG4GtXxR2c8YMHTdpd12vMOmMUO9vpaNe0sUY=";
> +
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/mcmah309/mdbook-tools/releases/tag/v${version}";
```

If you intent to keep a changelog when you create a new release.

From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rosbags: init at 0.10.11
Date: Thu, 12 Jun 2025 22:51:41 +0000
Message-ID: <416210.rc2143780964@nixpkgs.nixlore.dev>
In-Reply-To: <416210.patch.654c6df53a56@nixpkgs.nixlore.dev>
References: <416210@nixpkgs.nixlore.dev> <416210.patch.654c6df53a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416210#discussion_r2143780964
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/declinate/default.nix b/pkgs/development/python-modules/declinate/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "declinate";
> +  version = "0.0.6";
> +  pyproject = true;
> +
> +  src = fetchFromGitLab {
> +    owner = "ternaris";
> +    repo = "declinate";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

`tag` is usually preferred over `rev` to prevent accidentally fetching a branch with the same name

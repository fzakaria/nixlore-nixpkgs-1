From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clap-info: init at 1.2.2
Date: Thu, 31 Jul 2025 03:18:35 +0000
Message-ID: <423576.rc2244256197@nixpkgs.nixlore.dev>
In-Reply-To: <423576.patch.30cd02bd2855@nixpkgs.nixlore.dev>
References: <423576@nixpkgs.nixlore.dev> <423576.patch.30cd02bd2855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423576#discussion_r2244256197
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clap-info/package.nix b/pkgs/by-name/cl/clap-info/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "free-audio";
> +    repo = "clap-info";
> +    rev = "v${finalAttrs.version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-H2Nxx+p8uxm82qJbwfkKlAzyJkqC7c5tIexgghv38cY=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "free-audio";
    repo = "clap-info";
    tag = "v${finalAttrs.version}";
    fetchSubmodules = true;
    hash = "sha256-H2Nxx+p8uxm82qJbwfkKlAzyJkqC7c5tIexgghv38cY=";
  };
```

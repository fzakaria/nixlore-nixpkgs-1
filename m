From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Fri, 05 Jan 2024 12:44:05 +0000
Message-ID: <277459.rc1442828016@nixpkgs.nixlore.dev>
In-Reply-To: <277459.patch.39dc8f893c3a@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.patch.39dc8f893c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1442828016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  pname = "treedome";
> +  version = "0.3.3";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "solver-orgz";
> +    repo = "treedome";
> +    rev = "${version}";

```suggestion
    rev = version;
```

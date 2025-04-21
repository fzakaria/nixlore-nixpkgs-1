From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.colcon-argcomplete: init at 0.3.3
Date: Mon, 21 Apr 2025 20:24:42 +0000
Message-ID: <397139.rc2052954056@nixpkgs.nixlore.dev>
In-Reply-To: <397139.patch.7ebc598a9695@nixpkgs.nixlore.dev>
References: <397139@nixpkgs.nixlore.dev> <397139.patch.7ebc598a9695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397139#discussion_r2052954056
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-argcomplete/default.nix b/pkgs/development/python-modules/colcon-argcomplete/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "colcon-argcomplete";
> +  version = "0.3.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "colcon";
> +    repo = "colcon-argcomplete";
> +    tag = "0.3.3";

```suggestion
    tag = version;
```

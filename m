From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Posting: init at 1.10.0
Date: Fri, 02 Aug 2024 18:09:35 +0000
Message-ID: <325971.rc1702168804@nixpkgs.nixlore.dev>
In-Reply-To: <325971.patch.450aab327215@nixpkgs.nixlore.dev>
References: <325971@nixpkgs.nixlore.dev> <325971.patch.450aab327215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325971#discussion_r1702168804
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "posting";
> +  version = "1.10.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "darrenburns";
> +    repo = "posting";
> +    rev = version;

```suggestion
    rev = f"refs/tags/${version}";
```

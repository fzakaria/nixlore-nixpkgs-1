From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] git-dump: init at 1.0.8
Date: Tue, 11 Mar 2025 14:48:10 +0000
Message-ID: <388988.rc1989465369@nixpkgs.nixlore.dev>
In-Reply-To: <388988.patch.ec744fd47274@nixpkgs.nixlore.dev>
References: <388988@nixpkgs.nixlore.dev> <388988.patch.ec744fd47274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388988#discussion_r1989465369
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-dumper/package.nix b/pkgs/by-name/gi/git-dumper/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "git-dumper";
> +  version = "1.0.8";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "arthaud";
> +    repo = "git-dumper";
> +    rev = version;

```suggestion
    tag = version;
```

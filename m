From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: init at 0.4.0
Date: Thu, 15 May 2025 21:29:31 +0000
Message-ID: <407462.rc2091986208@nixpkgs.nixlore.dev>
In-Reply-To: <407462.patch.178ea53f4009@nixpkgs.nixlore.dev>
References: <407462@nixpkgs.nixlore.dev> <407462.patch.178ea53f4009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407462#discussion_r2091986208
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oniux/package.nix b/pkgs/by-name/on/oniux/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "oniux";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.torproject.org";
> +    owner = "tpo/core";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

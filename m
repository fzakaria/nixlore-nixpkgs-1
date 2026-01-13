From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Tue, 13 Jan 2026 22:59:44 +0000
Message-ID: <398667.rc2688391520@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2589552809@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2589552809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2688391520
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    nodejs_22
> +    pnpm_10.configHook
> +    git
> +  ];
> +
> +  dontCheckForBrokenSymlinks = true;

works for me with `fetcherVersion = 2;`. so we can remove it:

```suggestion
```

From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilitePlugins: init at 3.5.19
Date: Tue, 26 Nov 2024 21:52:11 +0000
Message-ID: <355505.rc1859272057@nixpkgs.nixlore.dev>
In-Reply-To: <355505.patch.616acf5388fb@nixpkgs.nixlore.dev>
References: <355505@nixpkgs.nixlore.dev> <355505.patch.616acf5388fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355505#discussion_r1859272057
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/plugins.nix b/pkgs/by-name/re/reposilite/plugins.nix
> @@ -0,0 +1,44 @@
> [...]
> +  newScope,
> +  reposilite,
> +}:
> +lib.makeScope newScope (
> +  self:
> +  let
> +    inherit (reposilite) version;
> +

```suggestion
  {
```

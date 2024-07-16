From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcurl: init at 2024.07.10
Date: Tue, 16 Jul 2024 07:41:53 +0000
Message-ID: <325779.rc1678912493@nixpkgs.nixlore.dev>
In-Reply-To: <325779.patch.206d68e865a6@nixpkgs.nixlore.dev>
References: <325779@nixpkgs.nixlore.dev> <325779.patch.206d68e865a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325779#discussion_r1678912493
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcurl/package.nix b/pkgs/by-name/wc/wcurl/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  curl,
> +  fetchFromGitLab,
> +  installShellFiles,
> +  nix-update-script,
> +  shunit2,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```

(Sorry, last suggestion)

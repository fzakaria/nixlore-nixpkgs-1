From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npkill: init at 0.12.2
Date: Fri, 19 Jul 2024 11:00:34 +0000
Message-ID: <326387.rc1684211305@nixpkgs.nixlore.dev>
In-Reply-To: <326387.patch.beffd3840113@nixpkgs.nixlore.dev>
References: <326387@nixpkgs.nixlore.dev> <326387.patch.beffd3840113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326387#discussion_r1684211305
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npkill/package.nix b/pkgs/by-name/np/npkill/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "npkill";
> +  version = "0.12.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "voidcosmos";
> +    repo = pname;

```suggestion
    repo = "npkill";
```

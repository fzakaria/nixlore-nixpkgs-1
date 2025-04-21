From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dleyna: 0.7.0 -> 0.8.3
Date: Mon, 21 Apr 2025 08:35:09 +0000
Message-ID: <400157.rc2052134512@nixpkgs.nixlore.dev>
In-Reply-To: <400157.patch.562172f0bad1@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev> <400157.patch.562172f0bad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157#discussion_r2052134512
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dl/dleyna/package.nix b/pkgs/by-name/dl/dleyna/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  setupHook = ./setup-hook.sh;
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "World";
> +    repo = "dLeyna";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-ti4yF8sALpWyrdQTt/jVrMKQ4PLhakEi620fJNMxT0c=";

```suggestion
    hash = "sha256-ti4yF8sALpWyrdQTt/jVrMKQ4PLhakEi620fJNMxT0c=";
```

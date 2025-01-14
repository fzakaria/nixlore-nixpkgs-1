From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt-panel-profiles: init at 1.1
Date: Tue, 14 Jan 2025 20:34:59 +0000
Message-ID: <368665.rc1915565538@nixpkgs.nixlore.dev>
In-Reply-To: <368665.patch.eeb060be62ee@nixpkgs.nixlore.dev>
References: <368665@nixpkgs.nixlore.dev> <368665.patch.eeb060be62ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368665#discussion_r1915565538
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    substituteInPlace usr/share/lxqt-panel-profiles/lxqt-panel-profiles.py \
> +    --replace-fail "qdbus" "${qt6.qttools}/bin/qdbus"
> +  '';
> +
> +  meta = {
> +    description = "";
> +    homepage = "https://codeberg.org/MrReplikant/lxqt-panel-profiles/";

```suggestion
    homepage = "https://codeberg.org/MrReplikant/lxqt-panel-profiles/";
    changelog = "https://codeberg.org/MrReplikant/lxqt-panel-profiles/releases/tag/${version}";
```

Let's add a changelog here.

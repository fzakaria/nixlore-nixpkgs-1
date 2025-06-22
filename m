From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 22 Jun 2025 08:30:06 +0000
Message-ID: <418925.rc2160264055@nixpkgs.nixlore.dev>
In-Reply-To: <418925.patch.2f7be1c414cb@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.patch.2f7be1c414cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2160264055
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildInputs = [ liblo ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/gesellkammer/pyliblo3/";
> +    description = "Python wrapper for the liblo OSC library";
> +    changelog = "https://github.com/gesellkammer/pyliblo3/blob/${src.rev}/NEWS";

```suggestion
    changelog = "https://github.com/gesellkammer/pyliblo3/blob/${src.tag}/NEWS";
```

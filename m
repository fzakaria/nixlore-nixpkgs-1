From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hextazy: init at 0.2
Date: Fri, 05 Jul 2024 12:10:08 +0000
Message-ID: <324795.rc1666731581@nixpkgs.nixlore.dev>
In-Reply-To: <324795.patch.310919e07110@nixpkgs.nixlore.dev>
References: <324795@nixpkgs.nixlore.dev> <324795.patch.310919e07110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324795#discussion_r1666731581
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hextazy/package.nix b/pkgs/by-name/he/hextazy/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cargoHash = "sha256-5Z+ptr1JmeiP4hK8k+M1d189I0X53/jRUEFwgWGK3xQ=";
> +
> +  doInstallCheck = true;
> +
> +  meta = with lib; {
> +    description = "TUI hexeditor in Rust with colored bytes.";
> +    homepage = "https://github.com/faelian/hextazy";
> +    changelog = "https://github.com/faelian/hextazy/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/faelian/hextazy/releases/tag/${src.rev}";
```

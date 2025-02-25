From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.4 -> 0.5
Date: Tue, 25 Feb 2025 19:01:17 +0000
Message-ID: <385082.rc1970366983@nixpkgs.nixlore.dev>
In-Reply-To: <385082.patch.41bae9cef253@nixpkgs.nixlore.dev>
References: <385082@nixpkgs.nixlore.dev> <385082.patch.41bae9cef253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385082#discussion_r1970366983
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
> @@ -6,30 +6,28 @@
> [...]
>      description = "A TUI for Jujutsu VCS";
>      homepage = "https://github.com/idursun/jjui";
> +    changelog = "https://github.com/<repo>/<package>/releases/tag/v${version}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [
>        adda
>      ];
> +    platforms = lib.platforms.all;

This is automatically set by buildGoModule.

Further, Go is not implemented in all archs anq OSes yet.

```suggestion
```

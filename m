From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errands: init at 45.1.9
Date: Fri, 05 Jan 2024 18:10:37 +0000
Message-ID: <278951.rc1443206969@nixpkgs.nixlore.dev>
In-Reply-To: <278951.r1806562802@nixpkgs.nixlore.dev>
References: <278951@nixpkgs.nixlore.dev> <278951.r1806562802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278951#discussion_r1443206969
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/errands/default.nix b/pkgs/applications/misc/errands/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, meson
> +, ninja
> +, desktop-file-utils
> +, pkg-config
> +, appstream
> +, libsecret
> +}:
> +python3Packages.buildPythonApplication rec {

```suggestion
}:

python3Packages.buildPythonApplication rec {
```

From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reactionmenu: init at 3.1.7
Date: Wed, 23 Apr 2025 11:41:17 +0000
Message-ID: <397413.rc2055863942@nixpkgs.nixlore.dev>
In-Reply-To: <397413.patch.94ab289a6eb3@nixpkgs.nixlore.dev>
References: <397413@nixpkgs.nixlore.dev> <397413.patch.94ab289a6eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397413#discussion_r2055863942
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reactionmenu/default.nix b/pkgs/development/python-modules/reactionmenu/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildPythonPackage {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "Defxult";
> +    repo = "reactionmenu";
> +    tag = "v${version}";
> +    hash = "sha256-ENo8GWbeK2Jk/N9yU3NIkjxeFRUBZEN1wl9DC/2HBGM=";

```suggestion
    hash = "sha256-ftRrpNOJIa2DSBr9YOH3Bhn8iXE1Pgtv0f57/rsCqJU=";
```

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddsmt: init at 2.0.3
Date: Sun, 25 Feb 2024 17:26:41 +0000
Message-ID: <291341.rc1501863429@nixpkgs.nixlore.dev>
In-Reply-To: <291341.patch.42ac57986eb3@nixpkgs.nixlore.dev>
References: <291341@nixpkgs.nixlore.dev> <291341.patch.42ac57986eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291341#discussion_r1501863429
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddsmt/package.nix b/pkgs/by-name/dd/ddsmt/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +let
> +  version = "2.0.3";
> +in
> +python3Packages.buildPythonApplication {
> +  inherit version;
> +
> +  pname = "ddsmt";

That being said,

```suggestion
  pname = "ddsmt";
  inherit version;
```

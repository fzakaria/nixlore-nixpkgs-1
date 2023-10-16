From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncrclone: init at unstable-2023-03-23
Date: Mon, 16 Oct 2023 15:22:00 +0000
Message-ID: <261425.rc1360851195@nixpkgs.nixlore.dev>
In-Reply-To: <261425.patch.05e563196114@nixpkgs.nixlore.dev>
References: <261425@nixpkgs.nixlore.dev> <261425.patch.05e563196114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261425#discussion_r1360851195
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncrclone/package.nix b/pkgs/by-name/sy/syncrclone/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "syncrclone";
> +  version = "20230310.0.BETA";

```suggestion
  version = "unstable-2023-03-23";
```

This is the exact date the rev 137c9c4cc737a383b23cd9a5a21bb079e6a8fc59 was released.

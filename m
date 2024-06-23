From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Sun, 23 Jun 2024 21:34:41 +0000
Message-ID: <321601.rc1650189947@nixpkgs.nixlore.dev>
In-Reply-To: <321601.patch.711058531067@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev> <321601.patch.711058531067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#discussion_r1650189947
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ludios_wpull/default.nix b/pkgs/development/python-modules/ludios_wpull/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  # Test suite has tests that fail on all platforms
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Web crawler; fork of wpull used by grab-site";
> +    homepage = "https://github.com/ArchiveTeam/ludios_wpull";
> +    license = lib.licenses.gpl3;
> +    maintainers = with maintainers; [ ivan ];

```suggestion
    maintainers = with lib.maintainers; [ ivan ];
```

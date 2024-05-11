From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Filebrowser service
Date: Sat, 11 May 2024 20:51:42 +0000
Message-ID: <306615.rc1597506027@nixpkgs.nixlore.dev>
In-Reply-To: <306615.patch.1bb59ab0e1d4@nixpkgs.nixlore.dev>
References: <306615@nixpkgs.nixlore.dev> <306615.patch.1bb59ab0e1d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306615#discussion_r1597506027
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/filebrowser.nix b/nixos/tests/filebrowser.nix
> @@ -0,0 +1,16 @@
> +import ./make-test-python.nix ({ lib, ... }:
> +
> +{
> +  name = "filebrowser";
> +  meta.maintainers = lib.maintainers.sqlazer;

```suggestion
  meta.maintainers = [ lib.maintainers.sqlazer ];
```

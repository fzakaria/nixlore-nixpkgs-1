From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: adopt some orphaned packages
Date: Tue, 30 Apr 2024 07:38:04 +0000
Message-ID: <307560.rc1584281038@nixpkgs.nixlore.dev>
In-Reply-To: <307560.patch.27262b7d8230@nixpkgs.nixlore.dev>
References: <307560@nixpkgs.nixlore.dev> <307560.patch.27262b7d8230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307560#discussion_r1584281038
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sops/default.nix b/pkgs/tools/security/sops/default.nix
> @@ -22,7 +22,7 @@ buildGoModule rec {
>      description = "Simple and flexible tool for managing secrets";
>      changelog = "https://github.com/getsops/sops/blob/v${version}/CHANGELOG.rst";
>      mainProgram = "sops";
> -    maintainers = [ ];
> +    maintainers = with maintainers; [ Scrumplex Mic92 ];

```suggestion
    maintainers = with maintainers; [ Scrumplex mic92 ];
```

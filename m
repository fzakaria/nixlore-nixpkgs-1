From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli-extensions.ssh: init at 2.0.5
Date: Mon, 19 Aug 2024 06:15:39 +0000
Message-ID: <334452.rc1721260527@nixpkgs.nixlore.dev>
In-Reply-To: <334452.patch.b61aaa74ae54@nixpkgs.nixlore.dev>
References: <334452@nixpkgs.nixlore.dev> <334452.patch.b61aaa74ae54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334452#discussion_r1721260527
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
> @@ -42,6 +42,20 @@
>      ];
>      meta.maintainers = with lib.maintainers; [ giggio ];
>    };
> +  ssh = mkAzExtension rec {

We try to keep this sorted alphabetically, so this should go underneath rdbms-connect.

From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: update nim1 v1.6.14 -> v1.6.18 and nim2 v2.0.0 -> v2.0.2
Date: Fri, 22 Dec 2023 23:42:05 +0000
Message-ID: <276161.rc1435394554@nixpkgs.nixlore.dev>
In-Reply-To: <276161.patch.1623bdca4f17@nixpkgs.nixlore.dev>
References: <276161@nixpkgs.nixlore.dev> <276161.patch.1623bdca4f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276161#discussion_r1435394554
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -513,7 +506,7 @@ self: super: {
>        };
>      in
>      super.fruzzy.overrideAttrs (old: {
> -      buildInputs = [ nim ];
> +      buildInputs = [ nim1 ];

This is the core change, all other changes are just formatting via `nixpkgs-fmt`, but I can revert them if needed

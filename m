From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 23:18:20 +0000
Message-ID: <378966.rc1953538879@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1952876529@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1952876529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1953538879
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7689,6 +7689,8 @@ self: super: with self; {
>  
>    llm = callPackage ../development/python-modules/llm { };
>  
> +  llm-anthropic = callPackage ../development/python-modules/llm-anthropic { };

Unrelated indeed, added accidentaly after a rebase while testing something. Removed now.

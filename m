From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] defold: init at 1.9.8
Date: Wed, 19 Mar 2025 14:48:45 +0000
Message-ID: <390803.rc2003535679@nixpkgs.nixlore.dev>
In-Reply-To: <390803.patch.785ee2d81731@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev> <390803.patch.785ee2d81731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803#discussion_r2003535679
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -445,6 +445,13 @@ lib.mapAttrs mkLicense ({
>      fullName = "curl License";
>    };
>  
> +  defold = {
> +    fullName = "Defold License";

Given this will only ever be used by one package, maybe it'd make more sense to inline it?

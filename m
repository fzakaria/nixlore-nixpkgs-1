From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] defold: init at 1.9.8
Date: Wed, 19 Mar 2025 16:52:26 +0000
Message-ID: <390803.rc2003820172@nixpkgs.nixlore.dev>
In-Reply-To: <390803.rc2003535679@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev> <390803.rc2003535679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803#discussion_r2003820172
X-GitHub-Login: musjj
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

Alright, I've inlined it.

From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.45.2 -> 0.45.3
Date: Sun, 09 Mar 2025 10:28:38 +0000
Message-ID: <388401.rc1986285189@nixpkgs.nixlore.dev>
In-Reply-To: <388401.patch.37808a6c32c6@nixpkgs.nixlore.dev>
References: <388401@nixpkgs.nixlore.dev> <388401.patch.37808a6c32c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388401#discussion_r1986285189
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/anytype-heart/default.nix b/pkgs/by-name/an/anytype/anytype-heart/default.nix
> @@ -12,12 +12,12 @@
>  let
>    tantivy-go = callPackage ../tantivy-go { };
>    pname = "anytype-heart";
> -  version = "0.39.10";
> +  version = "0.40.0-spacestore";

This was released last week, two weeks after `0.45.3`. I think we should use `0.39.11` to be safe, since this is a patch version update.

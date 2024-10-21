From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix indentation in strings
Date: Mon, 21 Oct 2024 18:56:28 +0000
Message-ID: <350296.rc1809344047@nixpkgs.nixlore.dev>
In-Reply-To: <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
References: <350296@nixpkgs.nixlore.dev> <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350296#discussion_r1809344047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/dictd-db-collector.nix b/pkgs/servers/dict/dictd-db-collector.nix
> @@ -13,7 +13,7 @@
>  
>  let
>    link_arguments = map
> -    (x: '' "${x.filename}" '')
> +    (x: " ${x.filename} ")

Don't we loose the quoting and spacing here?

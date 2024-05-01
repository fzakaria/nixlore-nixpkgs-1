From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 12.0.7 -> 12.0.8
Date: Wed, 01 May 2024 10:55:01 +0000
Message-ID: <308096.rc1586173293@nixpkgs.nixlore.dev>
In-Reply-To: <308096.rc1585825889@nixpkgs.nixlore.dev>
References: <308096@nixpkgs.nixlore.dev> <308096.rc1585825889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308096#discussion_r1586173293
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/jetty/12.x.nix b/pkgs/servers/http/jetty/12.x.nix
> @@ -1,4 +1,4 @@
>  import ./common.nix {
> -  version = "12.0.7";
> -  hash = "sha256-n85MgRRWCaa7+KvGH1QyiQ03TFoAw7N2jPCJbmuGZNg=";
> +  version = "12.0.8";
> +  hash = "sha256-na5MgRRWCaa7+KvGH1QyiQ03TFoAw7N2jPCJbmuGZNg=";

Oops, thanks for the review! I fixed the hash.

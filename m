From: "callumio" <callumio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift-ls: init at 0.2.1
Date: Mon, 09 Sep 2024 14:16:50 +0000
Message-ID: <340767.rc1750358819@nixpkgs.nixlore.dev>
In-Reply-To: <340767.rc1750349867@nixpkgs.nixlore.dev>
References: <340767@nixpkgs.nixlore.dev> <340767.rc1750349867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340767#discussion_r1750358819
X-GitHub-Login: callumio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thrift-ls/package.nix b/pkgs/by-name/th/thrift-ls/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "aThrift Language Server";

Whoops...

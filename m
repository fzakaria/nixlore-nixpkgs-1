From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Elasticsearch 8.14.1 (including ELK stack.)
Date: Mon, 08 Jul 2024 11:18:21 +0000
Message-ID: <324787.rc1668448131@nixpkgs.nixlore.dev>
In-Reply-To: <324787.patch.6d70f0c32830@nixpkgs.nixlore.dev>
References: <324787@nixpkgs.nixlore.dev> <324787.patch.6d70f0c32830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324787#discussion_r1668448131
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elasticsearch8/package.nix b/pkgs/by-name/el/elasticsearch8/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    description = "Open Source, Distributed, RESTful Search Engine";
> +    sourceProvenance = with lib.sourceTypes; [
> +      binaryBytecode
> +      binaryNativeCode
> +    ];
> +    license = licenses.elastic20;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ apeschar basvandijk ];

@apeschar @basvandijk Is it okay for you to be the maintainer for elastic 8 as well ?

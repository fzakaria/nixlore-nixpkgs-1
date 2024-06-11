From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TiDB: 7.4.0 -> 8.1.0
Date: Tue, 11 Jun 2024 09:31:03 +0000
Message-ID: <317300.rc1634525711@nixpkgs.nixlore.dev>
In-Reply-To: <317300.patch.cc0447ed7b84@nixpkgs.nixlore.dev>
References: <317300@nixpkgs.nixlore.dev> <317300.patch.cc0447ed7b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317300#discussion_r1634525711
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tidb/default.nix b/pkgs/servers/tidb/default.nix
> @@ -2,31 +2,29 @@
> [...]
> +  subPackages = [ "cmd/tidb-server" ];
>  
>    meta = with lib; {
>      description = "An open-source, cloud-native, distributed, MySQL-Compatible database for elastic scale and real-time analytics";
>      homepage = "https://pingcap.com";
>      license = licenses.asl20;
> -    maintainers = [];
> +    maintainers = with maintainers; [ ];

Seems like you lost the adoption commit.

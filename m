From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: follow up 276984
Date: Sat, 30 Dec 2023 00:49:13 +0000
Message-ID: <277636.rc1438450344@nixpkgs.nixlore.dev>
In-Reply-To: <277636.patch.93986984b344@nixpkgs.nixlore.dev>
References: <277636@nixpkgs.nixlore.dev> <277636.patch.93986984b344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277636#discussion_r1438450344
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -12,24 +13,28 @@
>  let
>    self = beam;
>  
> +  versionAvailables = [ "25" "26" "24" ];

order is weird but it lets latestVersion stay at erlang_25

From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: drop replication_mode setting
Date: Mon, 13 May 2024 07:53:42 +0000
Message-ID: <309643.rc1598029593@nixpkgs.nixlore.dev>
In-Reply-To: <309643.rc1598021749@nixpkgs.nixlore.dev>
References: <309643@nixpkgs.nixlore.dev> <309643.rc1598021749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309643#discussion_r1598029593
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -71,6 +64,19 @@ in
>    };

Both mkRemovedOptionModule and mkRenamedOptionModule do something entirely different

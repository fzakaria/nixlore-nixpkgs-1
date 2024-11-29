From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools: use version
Date: Fri, 29 Nov 2024 07:52:27 +0000
Message-ID: <359930.rc1863092632@nixpkgs.nixlore.dev>
In-Reply-To: <359930.patch.9f332351e6d2@nixpkgs.nixlore.dev>
References: <359930@nixpkgs.nixlore.dev> <359930.patch.9f332351e6d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359930#discussion_r1863092632
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
> @@ -1,14 +1,14 @@
> [...]
>      url = "https://downloads.saleae.com/logic2/Logic-${version}-linux-x64.AppImage";
>      hash = "sha256-0GIZQKQDY3arDUlxjQKWOHDB3j76xVwkx5H+8q+d0Rc=";
>    };
>    desktopItem = makeDesktopItem {
> -    inherit name;
> -    exec = name;
> +    name = pname;
> +    exec = pname;

Not blocking, but this feels wrong.

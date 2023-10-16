From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-sync-server: init at 2.1.66
Date: Mon, 16 Oct 2023 21:37:32 +0000
Message-ID: <261166.rc1361289570@nixpkgs.nixlore.dev>
In-Reply-To: <261166.rc1360951995@nixpkgs.nixlore.dev>
References: <261166@nixpkgs.nixlore.dev> <261166.rc1360951995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261166#discussion_r1361289570
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/sync-server.nix b/pkgs/games/anki/sync-server.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "--bin"
> +    "anki-sync-server"
> +  ];
> +
> +  nativeBuildInputs = [ protobuf pkg-config ];
> +  env = {
> +    PROTOC = "${protobuf}/bin/protoc";
> +  };

Thanks, I knew libExe existed but couldn't remember the syntax!

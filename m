From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluer-tools: init at 0.17.2
Date: Fri, 06 Dec 2024 14:11:52 +0000
Message-ID: <343206.rc1873401376@nixpkgs.nixlore.dev>
In-Reply-To: <343206.patch.0c4fe9bcb68f@nixpkgs.nixlore.dev>
References: <343206@nixpkgs.nixlore.dev> <343206.patch.0c4fe9bcb68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343206#discussion_r1873401376
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluer-tools/package.nix b/pkgs/by-name/bl/bluer-tools/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  meta = {
> +    description = "A swiss army knife for GATT services, L2CAP and RFCOMM sockets on Linux";
> +    homepage = "https://github.com/bluez/bluer";
> +    license = lib.licenses.bsd2;
> +    maintainers = [ ];

New packages must have a maintainer.

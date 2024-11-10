From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codd: init at 0.1.6
Date: Sun, 10 Nov 2024 15:14:36 +0000
Message-ID: <338660.rc1835719279@nixpkgs.nixlore.dev>
In-Reply-To: <338660.rc1835710344@nixpkgs.nixlore.dev>
References: <338660@nixpkgs.nixlore.dev> <338660.rc1835710344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338660#discussion_r1835719279
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codd/generated.nix b/pkgs/by-name/co/codd/generated.nix
> @@ -0,0 +1,113 @@
> [...]
> +    resourcet
> +    streaming
> +    text
> +    time
> +    typed-process
> +    unliftio
> +  ];
> +

It only matters if you set strictDeps = true. I'm currently trying `strictDepsByDefault = true`, which has already found a lot of issues like this.

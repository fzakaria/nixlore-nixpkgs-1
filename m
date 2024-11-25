From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciinema_3: init at 3.0.0-rc.3
Date: Mon, 25 Nov 2024 20:35:23 +0000
Message-ID: <356056.rc1857313424@nixpkgs.nixlore.dev>
In-Reply-To: <356056.patch.27f056310829@nixpkgs.nixlore.dev>
References: <356056@nixpkgs.nixlore.dev> <356056.patch.27f056310829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356056#discussion_r1857313424
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciinema_3/package.nix b/pkgs/by-name/as/asciinema_3/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +        command-line tools, and sharing reproducible bug reports. It focuses on
> +        simplicity and interoperability, which makes it a popular choice among
> +        computer users working with the command-line, such as developers or
> +        system administrators.
> +      '';
> +      license = with lib.licenses; [ gpl3Plus ];
> +      mainProgram = "asciinema";
> +      maintainers = with lib.maintainers; [ jiriks74 ];

Please add yourself to maintainer-list.nix

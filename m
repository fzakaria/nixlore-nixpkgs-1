From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a-keys-path: init at 0.7.1
Date: Mon, 03 Feb 2025 04:01:44 +0000
Message-ID: <373994.rc1938736608@nixpkgs.nixlore.dev>
In-Reply-To: <373994.rc1938347489@nixpkgs.nixlore.dev>
References: <373994@nixpkgs.nixlore.dev> <373994.rc1938347489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373994#discussion_r1938736608
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    alsa-lib
> +  ];
> +
> +  meta = {
> +    homepage = "https://geegaz.itch.io/out-of-controls";
> +    description = "A short puzzle-platformer game made with Godot, running on GLES 2.0.";
> +    mainProgram = "a-keys-path";
> +    license = [ lib.licenses.gpl3Plus ];

> Also I am not sure if gpl3Plus or gpl3Only is correct

I am changing it to gpl3Only based on https://opensource.stackexchange.com/a/7761

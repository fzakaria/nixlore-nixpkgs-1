From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrypted: init at 0.127.0
Date: Thu, 16 Jan 2025 20:53:54 +0000
Message-ID: <373883.rc1919182990@nixpkgs.nixlore.dev>
In-Reply-To: <373883.rc1918981549@nixpkgs.nixlore.dev>
References: <373883@nixpkgs.nixlore.dev> <373883.rc1918981549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373883#discussion_r1919182990
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scrypted/package.nix b/pkgs/by-name/sc/scrypted/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    description = ''
> +      Scrypted is a high performance home video integration platform and NVR with smart detections.
> +    '';
> +    mainProgram = "scrypted-serve";
> +    homepage = "https://github.com/koush/scrypted";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;
> +    # maintainers = lib.maintainers [ ];

Intentionally left this open as I am not sure if you simply can become one :) And what it implies.

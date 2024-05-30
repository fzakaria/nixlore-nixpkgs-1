From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleBluez: init at 0.7.3, simpleDBus: init at 0.7.3, zmkBATx: init at 1.0.1
Date: Thu, 30 May 2024 11:43:00 +0000
Message-ID: <315844.rc1620549226@nixpkgs.nixlore.dev>
In-Reply-To: <315844.patch.91c4c979a93f@nixpkgs.nixlore.dev>
References: <315844@nixpkgs.nixlore.dev> <315844.patch.91c4c979a93f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315844#discussion_r1620549226
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simpleBluez/package.nix b/pkgs/by-name/si/simpleBluez/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    dbus
> +  ];
> +
> +  meta = with lib; {

No `meta.mainProgram` ?

From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] world-wall-clock: init at 0.1.4
Date: Tue, 25 Feb 2025 22:24:29 +0000
Message-ID: <306171.rc1970628513@nixpkgs.nixlore.dev>
In-Reply-To: <306171.rc1965905740@nixpkgs.nixlore.dev>
References: <306171@nixpkgs.nixlore.dev> <306171.rc1965905740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306171#discussion_r1970628513
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/world-wall-clock/package.nix b/pkgs/by-name/wo/world-wall-clock/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  pytestFlagsArray = [ "tests/*" ];
> +
> +  meta = {
> +    description = "A TUI application that provides a multi-timezone graphical clock in a terminal environment.";
> +    homepage = "https://github.com/ddelabru/world-wall-clock";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ ddelabru ];

The "binary" is actually `"wwclock"`, so I populated `mainProgram` with that.

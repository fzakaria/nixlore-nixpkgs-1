From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: init at 2.0.0-beta.6
Date: Wed, 18 Sep 2024 22:36:02 +0000
Message-ID: <342893.rc1765832422@nixpkgs.nixlore.dev>
In-Reply-To: <342893.patch.c9192412525c@nixpkgs.nixlore.dev>
References: <342893@nixpkgs.nixlore.dev> <342893.patch.c9192412525c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342893#discussion_r1765832422
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +      server ACLs, room directory changes, room alias transfers, account
> +      deactivation, room shutdown, and more.
> +
> +      A Synapse module is also available to apply the same rulesets the bot
> +      uses across an entire homeserver.
> +    '';
> +    license = licenses.afl3;
> +    maintainers = with maintainers; [ winter ];

@TheArcaneBrony Do let me know if you'd like to be added as a maintainer.

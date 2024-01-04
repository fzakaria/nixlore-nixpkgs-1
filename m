From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 04 Jan 2024 01:52:28 +0000
Message-ID: <274052.rc1441186617@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1803316313@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1803316313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1441186617
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/default.nix b/pkgs/servers/draupnir/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +      The bot by default includes support for bans, redactions, anti-spam,
> +      server ACLs, room directory changes, room alias transfers, account
> +      deactivation, room shutdown, and more.
> +
> +      A Synapse module is also available to apply the same rulesets the bot
> +      uses across an entire homeserver.
> +    '';
> +    license = licenses.csl;

```suggestion
    license = licenses.csl;
    mainProgram = "draupnir";
```

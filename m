From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lubelogger: init
Date: Mon, 19 Aug 2024 20:30:31 +0000
Message-ID: <335653.rc1722315487@nixpkgs.nixlore.dev>
In-Reply-To: <335653.rc1722313680@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev> <335653.rc1722313680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653#discussion_r1722315487
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
> @@ -0,0 +1,94 @@
> [...]
> +        default = 5000;
> +        readOnly = true; # Lubelogger does not allow you to configure the port it runs on
> +        type = types.port;
> +      };
> +
> +      user = mkOption {
> +        description = "User account under which Lubelogger runs.";
> +        default = "audiobookshelf";

```suggestion
        default = "lubelogger";
```

Forgive me for the duplicate comments. Getting a hang of the review interface.

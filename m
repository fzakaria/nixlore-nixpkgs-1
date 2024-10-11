From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Fri, 11 Oct 2024 01:05:26 +0000
Message-ID: <342877.rc1796285918@nixpkgs.nixlore.dev>
In-Reply-To: <342877.patch.0f9bf0515e65@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev> <342877.patch.0f9bf0515e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#discussion_r1796285918
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libloot/package.nix b/pkgs/by-name/li/libloot/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +      };
> +
> +      cargoHash = "sha256-h0Lm/jzCzD19JrJYk5yp8XvbhFNO3LKGbS7WPyw0GDk=";
> +
> +      lang = "c";
> +      header = "loot_condition_interpreter.h";
> +    };
> +  };

Do you think any of these should be promoted to `pkgs`? Could be done in another PR, of course, but if you think any in particular may be used by other packages maybe add a TOTO comment?

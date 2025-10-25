From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Sat, 25 Oct 2025 20:23:44 +0000
Message-ID: <412668.rc2463024173@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2463024173
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,188 @@
> [...]
> +      description = "Absolute path for where the LibreChat server will use as its data directory to store logs, user uploads, and generated images.";
> +    };
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 3080;
> +      example = 2309;
> +      description = "The value that will be passed to the PORT environment variable, telling LibreChat what to listen on.";
> +    };

```suggestion
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Tue, 23 Sep 2025 18:30:40 +0000
Message-ID: <388939.rc2373142346@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2373142346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,537 @@
> [...]
> +      description = ''
> +        Whether to open the firewall port for the [smtp server](#opt-services.postal.settings.smtp_server.default_port).
> +        Note that it won't open the ports for the healthcheck services or the web UI, which should be placed behind a web proxy.
> +      '';
> +    };
> +
> +    workers = mkOption {
> +      type = types.int;

```suggestion
      type = types.ints.positive;
```

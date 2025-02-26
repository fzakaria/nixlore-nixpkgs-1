From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmqadmin-ng: init at 0.24.0
Date: Wed, 26 Feb 2025 13:08:51 +0000
Message-ID: <385246.rc1971558662@nixpkgs.nixlore.dev>
In-Reply-To: <385246.patch.66399dc7bfba@nixpkgs.nixlore.dev>
References: <385246@nixpkgs.nixlore.dev> <385246.patch.66399dc7bfba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385246#discussion_r1971558662
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix b/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  # This requires a running rabbitmq instance to communicate with that needs
> +  # to be set up by hand. It should be possible to run tests in the future
> +  # if we ever add a `rabbitmqTestHook`, similar to the `postgresqlTestHook`.
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A command line tool for RabbitMQ that uses the HTTP API";

```suggestion
    description = "Command line tool for RabbitMQ that uses the HTTP API";
```

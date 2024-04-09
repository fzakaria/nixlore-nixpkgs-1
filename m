From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Tue, 09 Apr 2024 14:47:34 +0000
Message-ID: <302570.rc1557776614@nixpkgs.nixlore.dev>
In-Reply-To: <302570.rc1557574775@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev> <302570.rc1557574775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#discussion_r1557776614
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jotta-cli.md b/nixos/modules/services/networking/jotta-cli.md
> @@ -0,0 +1,17 @@
> +# Jottacloud Command-line Tool {#module-services-jotta-cli}

Sure, how about this?

# Jottacloud Command-line Tool {#module-services-jotta-cli}

[Jottacloud](https://jottacloud.com/) is a Norwegian cloud storage provider. Their data centers are located in Norway and are subject to Norwegian and European privacy laws.

The [Jottacloud Command-line Tool](https://docs.jottacloud.com/en/articles/1436834-jottacloud-command-line-tool) is a headless client for interacting with Jottacloud accounts. Features include automatic folder backup, file archival, webhooks, and remote host management.

The Jottacloud Command-line Tool consists of the `jotta-cli` client and the `jottad` daemon. This module adds `jotta-cli` to the environment and starts a user service that runs `jottad`.

## Quick Start {#module-services-jotta-cli-quick-start}

```nix
{
  user.services.jotta-cli.enabled = true;
}
```

This will start `jottad` using default settings. Run `jotta-cli --help` for a list of available commands.

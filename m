From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Sat, 12 Jul 2025 13:48:19 +0000
Message-ID: <424594.rc2202670716@nixpkgs.nixlore.dev>
In-Reply-To: <424594.patch.42a9db201fa3@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev> <424594.patch.42a9db201fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#discussion_r2202670716
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -766,79 +785,144 @@ in
> [...]
> +
>      };
>    };
> 
>    config = lib.mkIf cfg.enable (
>      lib.mkMerge [
>        {
> -        assertions = [

This diff is unnecessary long. It only adds the assertions for secrets not being defined as settings in the end.

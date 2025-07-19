From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Sat, 19 Jul 2025 17:18:13 +0000
Message-ID: <424594.rc2217379299@nixpkgs.nixlore.dev>
In-Reply-To: <424594.rc2202670716@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev> <424594.rc2202670716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#discussion_r2217379299
X-GitHub-Login: Ma27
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

Hint: "hide whitespace" makes a review wayy easier.

(doesn't change the fact that I'm still unhappy about the verbose diffs the formatter causes even though the RFC claimed it wouldn't have noisy diffs).

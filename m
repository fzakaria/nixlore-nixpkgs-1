From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tgpt: 2.0.4 -> 2.7.1, set `passthru.updateScript`, move to `by-name`
Date: Fri, 09 Feb 2024 09:36:13 +0000
Message-ID: <286236.rc1484077350@nixpkgs.nixlore.dev>
In-Reply-To: <286236.rc1483341630@nixpkgs.nixlore.dev>
References: <286236@nixpkgs.nixlore.dev> <286236.rc1483341630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286236#discussion_r1484077350
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tgpt/package.nix b/pkgs/by-name/tg/tgpt/package.nix
> @@ -1,26 +1,29 @@
>  { lib
>  , buildGoModule
>  , fetchFromGitHub
> +, nix-update-script

> If the bot picked up the release without setting passthru.updateScript, I wouldn't have started this PR :)

The bot didn't create an update because of the failing tests. `nix-update` works usually fine for manual updates.

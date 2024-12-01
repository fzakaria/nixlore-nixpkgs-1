From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: do not use unqualified 'cat' in execStart script
Date: Sun, 01 Dec 2024 21:42:30 +0000
Message-ID: <280720.rc1865024503@nixpkgs.nixlore.dev>
In-Reply-To: <280720.rc1864945415@nixpkgs.nixlore.dev>
References: <280720@nixpkgs.nixlore.dev> <280720.rc1864945415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280720#discussion_r1865024503
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -123,7 +126,7 @@ in {
>          Type = "simple";
>          DynamicUser = true;
>          StateDirectory = name;
> -        ExecStart = "${anki-sync-server-run}/bin/anki-sync-server-run";
> +        ExecStart = anki-sync-server-run;

Did you test your approach?

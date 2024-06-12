From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-meta: add defaults for messenger
Date: Wed, 12 Jun 2024 20:35:02 +0000
Message-ID: <307803.rc1637050249@nixpkgs.nixlore.dev>
In-Reply-To: <307803.patch.0e4c40bac618@nixpkgs.nixlore.dev>
References: <307803@nixpkgs.nixlore.dev> <307803.patch.0e4c40bac618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307803#discussion_r1637050249
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -541,6 +541,7 @@ in {
>  
>              bridge = {
>                username_template = mkDefault "facebook_{{.}}";
> +              management_room_text.welcome = "Hello, I'm an Facebook bridge bot.";

And very similar mistakes are all over the diff..

```suggestion
              management_room_text.welcome = "Hello, I'm a Facebook bridge bot.";
```

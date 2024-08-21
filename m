From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce-plugins: init
Date: Wed, 21 Aug 2024 16:01:52 +0000
Message-ID: <336097.rc1725352175@nixpkgs.nixlore.dev>
In-Reply-To: <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
References: <336097@nixpkgs.nixlore.dev> <336097.patch.e496fb1bb91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336097#discussion_r1725352175
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/plugins/elo1lson/90s-anime/default.nix b/pkgs/applications/editors/lapce/plugins/elo1lson/90s-anime/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +lapce-utils.pluginFromRegistry {
> +  author = "elo1lson";
> +  name = "90s-anime";
> +  version = "0.1.0";
> +  hash = "sha256-XDpidaJY3yAQEJ0IjjW9OZFKLWPt5Hn71A7SX3r+110=";
> +  meta = {
> +    description = "A tasteful but still practical colorful theme for Lapce. Great for purple color lovers <3.";

```suggestion
    description = "Tasteful but still practical colorful theme for Lapce. Great for purple color lovers <3";
```

From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Fri, 04 Apr 2025 00:38:45 +0000
Message-ID: <287923.rc2027926264@nixpkgs.nixlore.dev>
In-Reply-To: <287923.patch.84d174e31287@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.patch.84d174e31287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r2027926264
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,232 @@
> [...]
> +
> +        Optionally an alternative webUI can be easily set. VueTorrent for example:
> +        ```nix
> +        {
> +          Preferences = {
> +            WebUI = {
> +              AlternativeUIEnabled = true;
> +              RootFolder = "${pkgs.vuetorrent}/share/vuetorrent";

```suggestion
              RootFolder = "''${pkgs.vuetorrent}/share/vuetorrent";
```

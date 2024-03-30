From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sat, 30 Mar 2024 18:55:59 +0000
Message-ID: <287923.rc1545478494@nixpkgs.nixlore.dev>
In-Reply-To: <287923.patch.84d174e31287@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.patch.84d174e31287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r1545478494
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,182 @@
> [...]
> +        Free-form settings mapped to the `qBittorrent.conf` file in the profile.
> +        Refer to <https://github.com/qbittorrent/qBittorrent/wiki/Explanation-of-Options-in-qBittorrent>
> +        you will probably want to run qBittorrent locally once to use the webui to generate the password before setting anything here.
> +      '';
> +      example = literalExpression ''
> +        {
> +          LegalNotice.Accepted = true;
> +          Prefences = {

```suggestion
          Preferences = {
```

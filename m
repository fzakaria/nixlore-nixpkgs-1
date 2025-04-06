From: "alexandrutocar" <alexandrutocar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] baikal: init at 0.10.1
Date: Sun, 06 Apr 2025 12:08:00 +0000
Message-ID: <370473.rc2030132877@nixpkgs.nixlore.dev>
In-Reply-To: <370473.patch.30fe7315db90@nixpkgs.nixlore.dev>
References: <370473@nixpkgs.nixlore.dev> <370473.patch.30fe7315db90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370473#discussion_r2030132877
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/baikal.nix b/nixos/modules/services/web-apps/baikal.nix
> @@ -0,0 +1,134 @@
> [...]
> +  common-name = "baikal";
> +  cfg = config.services.baikal;
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.wrvsrx ];
> +  options = {
> +    services.baikal = {
> +      enable = lib.mkEnableOption "tt-rss";

```suggestion
      enable = lib.mkEnableOption "baikal";
```

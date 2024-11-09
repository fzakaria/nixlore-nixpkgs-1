From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dashy-ui: init at 3.1.1-unstable-2024-07-14
Date: Sat, 09 Nov 2024 05:09:01 +0000
Message-ID: <349149.rc1835278576@nixpkgs.nixlore.dev>
In-Reply-To: <349149.patch.7f76ced7336f@nixpkgs.nixlore.dev>
References: <349149@nixpkgs.nixlore.dev> <349149.patch.7f76ced7336f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349149#discussion_r1835278576
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dashy.nix b/nixos/modules/services/web-apps/dashy.nix
> @@ -0,0 +1,165 @@
> [...]
> +  cfg = config.services.dashy;
> +in
> +{
> +  options.services.dashy = {
> +    enable = mkEnableOption ''
> +      Dashy, a highly customizable, easy to use, privacy-respecting dashboard app.
> +
> +      Note that this builds a static web app as opposed to running a full node server, unlike the default docker image.

```suggestion
      Note that this builds a static web app as opposed to running a full node server, unlike the default docker image.
      
```

From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/suwayomi-server: init at 0.7.0
Date: Thu, 18 Jan 2024 22:24:59 +0000
Message-ID: <281871.rc1458039592@nixpkgs.nixlore.dev>
In-Reply-To: <281871@nixpkgs.nixlore.dev>
References: <281871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281871#discussion_r1458039592
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.md b/nixos/modules/services/web-apps/tachidesk-server.md
> @@ -0,0 +1,108 @@
> [...]
> +    openFirewall = true;
> +    
> +    settings = {
> +      server.port = 4567;
> +      server = {
> +        basicAuthEnabled = true;
> +        basicAuthUsername = "username";
> +

Seems like editor config is complaining about some whitespace.

```suggestion

    settings = {
      server.port = 4567;
      server = {
        basicAuthEnabled = true;
        basicAuthUsername = "username";

```

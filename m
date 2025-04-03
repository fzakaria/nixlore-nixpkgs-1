From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gancio: add sendmail to path, make cli easier to use
Date: Thu, 03 Apr 2025 12:10:06 +0000
Message-ID: <395737.rc2026865159@nixpkgs.nixlore.dev>
In-Reply-To: <395737.patch.052423a7e94c@nixpkgs.nixlore.dev>
References: <395737@nixpkgs.nixlore.dev> <395737.patch.052423a7e94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395737#discussion_r2026865159
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -210,6 +217,11 @@ in
>            NODE_ENV = "production";
>          };
>  
> +        path = [
> +          # required fro sendmail

```suggestion
          # required for sendmail
```

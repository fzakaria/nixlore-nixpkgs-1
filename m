From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: increase uwsgi buffer size
Date: Fri, 06 Dec 2024 14:57:58 +0000
Message-ID: <359037.rc1873471868@nixpkgs.nixlore.dev>
In-Reply-To: <359037.patch.4d8e8de0d9d6@nixpkgs.nixlore.dev>
References: <359037@nixpkgs.nixlore.dev> <359037.patch.4d8e8de0d9d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359037#discussion_r1873471868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -595,6 +595,7 @@ in {
>              plugins = ["python3"];
>              home = webEnv;
>              http = "127.0.0.1:18507";
> +            buffer-size = 32768;

```suggestion
            buffer-size = 8192;
```

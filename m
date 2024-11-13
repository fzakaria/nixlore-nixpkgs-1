From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: Remove mkaito
Date: Wed, 13 Nov 2024 12:00:04 +0000
Message-ID: <355650.rc1840133066@nixpkgs.nixlore.dev>
In-Reply-To: <355650.patch.8feba149a095@nixpkgs.nixlore.dev>
References: <355650@nixpkgs.nixlore.dev> <355650.patch.8feba149a095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355650#discussion_r1840133066
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acme-sh/package.nix b/pkgs/by-name/ac/acme-sh/package.nix
> @@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
>        - Cron job notifications for renewal or error etc.
>      '';
>      license = licenses.gpl3Only;
> -    maintainers = with lib.maintainers; [ mkaito ] ++ teams.serokell.members;
> +    maintainers = with lib.maintainers; teams.serokell.members;

```suggestion
    maintainers = lib.teams.serokell.members;
```

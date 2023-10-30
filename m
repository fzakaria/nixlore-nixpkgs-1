From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodejs_(14|16): drop
Date: Mon, 30 Oct 2023 22:12:01 +0000
Message-ID: <264358.rc1376854279@nixpkgs.nixlore.dev>
In-Reply-To: <264358.patch.72911a99d34a@nixpkgs.nixlore.dev>
References: <264358@nixpkgs.nixlore.dev> <264358.patch.72911a99d34a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264358#discussion_r1376854279
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -613,8 +615,11 @@ mapAliases ({
>    nixopsUnstable = nixops_unstable; # Added 2022-03-03
>    nixosTest = testers.nixosTest; # Added 2022-05-05
>    nmap-unfree = nmap; # Added 2021-04-06
> +  nodejs_14 = throw "nodejs_14 has been removed as it is EOL."; # Added 2023-30-10
> +  nodejs-slim_14 = throw "nodejs-slim_14 has been removed as it is EOL."; # Added 2023-30-10
>    nodejs-14_x = nodejs_14; # Added 2022-11-06
>    nodejs-slim-14_x = nodejs-slim_14; # Added 2022-11-06
> +  nodejs_16 = throw "nodejs_16 has been removed as it is EOL."; # Added 2023-30-10

```suggestion
  nodejs_16 = throw "nodejs_16 has been removed as it is EOL."; # Added 2023-10-30
```

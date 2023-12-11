From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: fix typo
Date: Mon, 11 Dec 2023 13:52:25 +0000
Message-ID: <273545.rc1422497361@nixpkgs.nixlore.dev>
In-Reply-To: <273545.patch.497903264eb6@nixpkgs.nixlore.dev>
References: <273545@nixpkgs.nixlore.dev> <273545.patch.497903264eb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273545#discussion_r1422497361
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -53,7 +53,7 @@ in {
>            desktop = mkOption {
>              type = types.nullOr types.path;
>              default = null;
> -            description = lib.mkDoc ".desktop file to modify. Only necessary if it uses the absolute path to the executable.";
> +            description = lib.mdDoc ".desktop file to modify. Only necessary if it uses the absolute path to the executable.";

```suggestion
            description = ".desktop file to modify. Only necessary if it uses the absolute path to the executable.";
```

`lib.mdDoc = lib.id` since 23.11.

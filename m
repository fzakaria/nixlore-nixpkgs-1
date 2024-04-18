From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podgrab: add user/group/dataDirectory options
Date: Thu, 18 Apr 2024 16:38:35 +0000
Message-ID: <297805.rc1571073689@nixpkgs.nixlore.dev>
In-Reply-To: <297805.patch.65251f102d3f@nixpkgs.nixlore.dev>
References: <297805@nixpkgs.nixlore.dev> <297805.patch.65251f102d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297805#discussion_r1571073689
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/podgrab.nix b/nixos/modules/services/misc/podgrab.nix
> @@ -22,28 +24,59 @@ in
>        example = 4242;
>        description = lib.mdDoc "The port on which Podgrab will listen for incoming HTTP traffic.";
>      };
> +
> +    dataDirectory = mkOption {
> +      type = types.path;
> +      default = "${stateDir}/downloads";

```suggestion
      default = "${stateDir}/data";
```

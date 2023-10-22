From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Sun, 22 Oct 2023 12:12:54 +0000
Message-ID: <262731.rc1367894568@nixpkgs.nixlore.dev>
In-Reply-To: <262731.patch.cae154a67eb8@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev> <262731.patch.cae154a67eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#discussion_r1367894568
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -20,6 +20,61 @@ in
> [...]
> +          default = "-";
> +          example = "10d";
> +          description = "File age";
> +        };
> +        options.argument = mkOption {
> +          type = types.str;
> +          default = "";
> +          example = "";

i feel like we can leave a better example... maybe `"10d`"?

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paup: Rename paup to paup-cli
Date: Fri, 01 Nov 2024 22:56:58 +0000
Message-ID: <341265.rc1826362373@nixpkgs.nixlore.dev>
In-Reply-To: <341265.rc1824988838@nixpkgs.nixlore.dev>
References: <341265@nixpkgs.nixlore.dev> <341265.rc1824988838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341265#discussion_r1826362373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1175,6 +1175,7 @@ mapAliases ({
>    partition-manager = libsForQt5.partitionmanager; # Added 2024-01-08
>    pash = throw "'pash' has been removed: abandoned by upstream. Use 'powershell' instead"; # Added 2023-09-16
>    patchelfStable = patchelf; # Added 2024-01-25
> +  paup = lib.warn "'paup' has been renamed to 'paup-cli'" paup-cli; # Added 2024-09-11

we need a general fix for this and not everyone trying to fix it on their own.

From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paup: Rename paup to paup-cli
Date: Sat, 02 Nov 2024 01:23:05 +0000
Message-ID: <341265.rc1826436978@nixpkgs.nixlore.dev>
In-Reply-To: <341265.rc1824988838@nixpkgs.nixlore.dev>
References: <341265@nixpkgs.nixlore.dev> <341265.rc1824988838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341265#discussion_r1826436978
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1175,6 +1175,7 @@ mapAliases ({
>    partition-manager = libsForQt5.partitionmanager; # Added 2024-01-08
>    pash = throw "'pash' has been removed: abandoned by upstream. Use 'powershell' instead"; # Added 2023-09-16
>    patchelfStable = patchelf; # Added 2024-01-25
> +  paup = lib.warn "'paup' has been renamed to 'paup-cli'" paup-cli; # Added 2024-09-11

FWIW, when I brought this up in the GNOME update PR, it was met with positive feedback and applied: https://github.com/NixOS/nixpkgs/pull/333911#discussion_r1777463411

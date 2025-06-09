From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcore2: drop
Date: Mon, 09 Jun 2025 17:19:25 +0000
Message-ID: <415362.rc2136130079@nixpkgs.nixlore.dev>
In-Reply-To: <415362.rc2136083255@nixpkgs.nixlore.dev>
References: <415362@nixpkgs.nixlore.dev> <415362.rc2136083255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415362#discussion_r2136130079
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1174,6 +1174,7 @@ mapAliases {
>    ma1sd = throw "ma1sd was dropped as it is unmaintained"; # Added 2024-07-10
>    mac = monkeysAudio; # Added 2024-11-30
>    MACS2 = macs2; # Added 2023-06-12
> +  mailcore2 = throw "'mailcore2' has been removed due to lack of upstream maintenance."; # Added 2025-01-25

Because I copy-pasted and forgot to change it, fixed.

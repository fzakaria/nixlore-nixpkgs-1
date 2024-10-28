From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/suricata: Fix module and add to module-list
Date: Mon, 28 Oct 2024 20:35:21 +0000
Message-ID: <349826.rc1819719268@nixpkgs.nixlore.dev>
In-Reply-To: <349826.patch.9e608d46a92c@nixpkgs.nixlore.dev>
References: <349826@nixpkgs.nixlore.dev> <349826.patch.9e608d46a92c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349826#discussion_r1819719268
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/settings.nix b/nixos/modules/services/networking/suricata/settings.nix
> @@ -540,10 +647,16 @@ in
>              enabled = mkOption {
>                type = types.either types.bool (types.enum [ "auto" ]);
>                default = "auto";
> +              description = ''
> +                Enable unix-command socket

Missing dot.

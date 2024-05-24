From: "yomaq" <yomaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add settingsFile option
Date: Fri, 24 May 2024 09:34:43 +0000
Message-ID: <314173.rc1613183175@nixpkgs.nixlore.dev>
In-Reply-To: <314173.rc1612994633@nixpkgs.nixlore.dev>
References: <314173@nixpkgs.nixlore.dev> <314173.rc1612994633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314173#discussion_r1613183175
X-GitHub-Login: yomaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -120,11 +132,6 @@ in
>              apply = lib.concatStringsSep ",";
>            };
>  
> -          SECRET_KEY_FILE = mkOption {

Thanks, fixed and I'll need to keep that in mind.

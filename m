From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.decora-wifi: init at 1.4
Date: Sun, 30 Mar 2025 16:38:27 +0000
Message-ID: <394560.rc2020197314@nixpkgs.nixlore.dev>
In-Reply-To: <394560.patch.93cb44e2d2c1@nixpkgs.nixlore.dev>
References: <394560@nixpkgs.nixlore.dev> <394560.patch.93cb44e2d2c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394560#discussion_r2020197314
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -1035,7 +1035,8 @@
>        ]; # missing inputs: decora
>      "decora_wifi" =
>        ps: with ps; [
> -      ]; # missing inputs: decora-wifi
> +      decora-wifi

Can you split this change off into a separate commit?

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/home-assistant: add support for amshan
Date: Sun, 12 Jan 2025 23:44:53 +0000
Message-ID: <355055.rc1912568444@nixpkgs.nixlore.dev>
In-Reply-To: <355055.patch.bbcb27714f08@nixpkgs.nixlore.dev>
References: <355055@nixpkgs.nixlore.dev> <355055.patch.bbcb27714f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355055#discussion_r1912568444
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -668,6 +668,7 @@ in {
>            "acer_projector"
>            "alarmdecoder"
>            "aurora_abb_powerone"
> +          "amshan"

Please separate custom components from integrated ones. Otherwise, it might get lost when pruning this list.

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/home-assistant: add support for amshan
Date: Mon, 13 Jan 2025 08:53:07 +0000
Message-ID: <355055.rc1912847074@nixpkgs.nixlore.dev>
In-Reply-To: <355055.rc1912568444@nixpkgs.nixlore.dev>
References: <355055@nixpkgs.nixlore.dev> <355055.rc1912568444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355055#discussion_r1912847074
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -668,6 +668,7 @@ in {
>            "acer_projector"
>            "alarmdecoder"
>            "aurora_abb_powerone"
> +          "amshan"

Like this (see updated patch)?

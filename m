From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: Add adaptive_lighting custom component
Date: Thu, 07 Dec 2023 15:08:48 +0000
Message-ID: <268756.rc1419115049@nixpkgs.nixlore.dev>
In-Reply-To: <268756.rc1419093958@nixpkgs.nixlore.dev>
References: <268756@nixpkgs.nixlore.dev> <268756.rc1419093958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268756#discussion_r1419115049
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -157,7 +157,8 @@ in {
>        default = [];
>        example = literalExpression ''
>          with pkgs.home-assistant-custom-components; [
> -          prometheus-sensor
> +          prometheus_sensor

This is indeed an error in the example, but please let's not add every new component as an example here.

In fact let's roll back changes to this file, because they'd need to go into a separate commit entirely.

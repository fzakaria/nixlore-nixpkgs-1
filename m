From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.tapo: init at 2.11.0 python3Packages.plugp100: init at 3.13.1
Date: Thu, 23 Nov 2023 17:18:34 +0000
Message-ID: <268729.rc1403620713@nixpkgs.nixlore.dev>
In-Reply-To: <268729.rc1399439498@nixpkgs.nixlore.dev>
References: <268729@nixpkgs.nixlore.dev> <268729.rc1399439498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268729#discussion_r1403620713
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/tapo-p100/default.nix b/pkgs/servers/home-assistant/custom-components/tapo-p100/default.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildHomeAssistantComponent,
> +  plugp100,
> +}:
> +buildHomeAssistantComponent rec {
> +  pname = "tapo-p100";

The current idea, not yet ratified in any way, is `home-assistant-custom-component."<owner>/<domain>"`.

That would prevent naming collisions in a very easy way, and also expose the `domain` name, of which only one of the same name can be installed at a time.

What does everyone think about this proposal?

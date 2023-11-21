From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.tapo: init at 2.11.0 python3Packages.plugp100: init at 3.13.1
Date: Tue, 21 Nov 2023 10:06:16 +0000
Message-ID: <268729.rc1400327929@nixpkgs.nixlore.dev>
In-Reply-To: <268729.patch.5908fd833735@nixpkgs.nixlore.dev>
References: <268729@nixpkgs.nixlore.dev> <268729.patch.5908fd833735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268729#discussion_r1400327929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/tapo/default.nix b/pkgs/servers/home-assistant/custom-components/tapo/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  buildHomeAssistantComponent,
> +  plugp100,
> +}:
> +buildHomeAssistantComponent rec {
> +  pname = "tapo";
> +  version = "v2.11.0";

```suggestion
  version = "2.11.0";
```
same as above

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components: Add smartir/xiaomi_miot/xiaomi_gateway3
Date: Fri, 19 Apr 2024 07:23:02 +0000
Message-ID: <305196.rc1571944427@nixpkgs.nixlore.dev>
In-Reply-To: <305196.patch.4eddeb46c42f@nixpkgs.nixlore.dev>
References: <305196@nixpkgs.nixlore.dev> <305196.patch.4eddeb46c42f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305196#discussion_r1571944427
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/smartir/default.nix b/pkgs/servers/home-assistant/custom-components/smartir/default.nix
> @@ -0,0 +1,37 @@
> +{ lib
> +, buildHomeAssistantComponent
> +, fetchFromGitHub
> +, home-assistant

```suggestion
, home-assistant
, aiofiles
, broadlink
```

We're in the correct callPackages scope, so you can consume dependencies here directly.

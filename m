From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.govee-led-wez: init at 0.0.15, home-assistant.custom-components.govee-lan: init at unstable-2023-06-10
Date: Wed, 06 Dec 2023 03:23:39 +0000
Message-ID: <270272.rc1416607694@nixpkgs.nixlore.dev>
In-Reply-To: <270272.patch.b363b8510ffb@nixpkgs.nixlore.dev>
References: <270272@nixpkgs.nixlore.dev> <270272.patch.b363b8510ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270272#discussion_r1416607694
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/govee-lan/default.nix b/pkgs/servers/home-assistant/custom-components/govee-lan/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, fetchFromGitHub
> +, govee-led-wez
> +}:
> +
> +buildHomeAssistantComponent {
> +  pname = "govee_lan";
> +  version = "unstable-2023-06-10";
> +  format = "other";

```suggestion
  owner = "wez";
  domain = "govee_lan";
  version = "unstable-2023-06-10";
```

The `format` defaults to `other`.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.somweb: init at 1.1.0
Date: Wed, 07 Aug 2024 10:21:43 +0000
Message-ID: <332967.rc1706761223@nixpkgs.nixlore.dev>
In-Reply-To: <332967.patch.b19db05d452e@nixpkgs.nixlore.dev>
References: <332967@nixpkgs.nixlore.dev> <332967.patch.b19db05d452e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332967#discussion_r1706761223
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/somweb/default.nix b/pkgs/servers/home-assistant/custom-components/somweb/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/taarskog/home-assistant-component-somweb/releases/tag/v${version}";
> +    description = "Custom component for Home Assistant to manage garage doors and gates by Sommer through SOMweb";
> +    homepage = "https://github.com/taarskog/home-assistant-component-somweb";
> +    maintainers = with maintainers; [ uvnikita ];
> +    license = licenses.mit;

What is the source for that license claim?

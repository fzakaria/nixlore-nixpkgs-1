From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dhcpcd: fix hostname via DHCP
Date: Wed, 26 Feb 2025 22:06:41 +0000
Message-ID: <385348.rc1972488093@nixpkgs.nixlore.dev>
In-Reply-To: <385348.patch.66db09eb6225@nixpkgs.nixlore.dev>
References: <385348@nixpkgs.nixlore.dev> <385348.patch.66db09eb6225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385348#discussion_r1972488093
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -117,6 +115,22 @@ in
> [...]
> +          received from the DHCP server.
> +
> +          ::: {.note}
> +          The hostname will be changed only if the current one is
> +          the empty string, `localhost` or `nixos`.
> +
> +          Polkit ([](#opt-security.polkit.enable)) is also required.
> +          :::

This text block has 4 space indentation instead of the normal 2?

From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/maubot: init
Date: Wed, 08 Nov 2023 22:49:18 +0000
Message-ID: <265368.rc1387283000@nixpkgs.nixlore.dev>
In-Reply-To: <265368.rc1386484843@nixpkgs.nixlore.dev>
References: <265368@nixpkgs.nixlore.dev> <265368.rc1386484843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265368#discussion_r1387283000
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/maubot.md b/nixos/modules/services/matrix/maubot.md
> @@ -0,0 +1,103 @@
> [...]
> +         default_location: New York
> +         default_units: M
> +         default_language:
> +         show_link: true
> +         show_image: false
> +       '';
> +     })
> +   ] ++ allOfficialPlugins;

it shows allOfficialPlugins, which isn't very discoverable otherwise

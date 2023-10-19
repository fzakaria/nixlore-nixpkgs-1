From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Rainbowcrack: init at 1.8
Date: Thu, 19 Oct 2023 20:40:34 +0000
Message-ID: <261760.rc1366088371@nixpkgs.nixlore.dev>
In-Reply-To: <261760.rc1363562296@nixpkgs.nixlore.dev>
References: <261760@nixpkgs.nixlore.dev> <261760.rc1363562296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261760#discussion_r1366088371
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firewalk/package.nix b/pkgs/by-name/fi/firewalk/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ libnet libpcap libdnet ];
> +
> +  meta = with lib; {
> +    description = "Gateway ACL scanner";
> +    homepage = "http://packetfactory.openwall.net/projects/firewalk/";
> +    platforms = platforms.linux;
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [  ];

PRs definitely have been held up from maintainers not being set, so I'm just recommending from that perspective

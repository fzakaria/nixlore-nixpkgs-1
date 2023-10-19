From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Rainbowcrack: init at 1.8
Date: Thu, 19 Oct 2023 20:34:59 +0000
Message-ID: <261760.rc1366082930@nixpkgs.nixlore.dev>
In-Reply-To: <261760.rc1363562296@nixpkgs.nixlore.dev>
References: <261760@nixpkgs.nixlore.dev> <261760.rc1363562296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261760#discussion_r1366082930
X-GitHub-Login: h7x4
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

Well, it's not strictly obligatory. It's written as an attribtute that [*should be set*](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes), but if you are very against it for some reason, it's okay.

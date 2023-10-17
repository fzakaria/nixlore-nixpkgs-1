From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firewalk: init at 5.0
Date: Tue, 17 Oct 2023 22:31:39 +0000
Message-ID: <261547.rc1362879916@nixpkgs.nixlore.dev>
In-Reply-To: <261547.rc1361489676@nixpkgs.nixlore.dev>
References: <261547@nixpkgs.nixlore.dev> <261547.rc1361489676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261547#discussion_r1362879916
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firewalk/default.nix b/pkgs/applications/networking/firewalk/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ libnet libpcap libdnet ];
> +
> +  meta = with lib; {
> +    description = "Gateway ACL scanner";
> +    homepage = "http://packetfactory.openwall.net/projects/firewalk/";
> +    platforms = platforms.linux;
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ tochiaha ];

New packages need a maintainer -> https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages

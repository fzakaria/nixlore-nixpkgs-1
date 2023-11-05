From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmpwn: init at 0.97b
Date: Sun, 05 Nov 2023 16:36:17 +0000
Message-ID: <265630.rc1382606756@nixpkgs.nixlore.dev>
In-Reply-To: <265630.patch.0ef601653342@nixpkgs.nixlore.dev>
References: <265630@nixpkgs.nixlore.dev> <265630.patch.0ef601653342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265630#discussion_r1382606756
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snmpwn/package.nix b/pkgs/by-name/sn/snmpwn/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mv $out/bin/snmpwn.rb $out/bin/snmpwn
> +  '';
> +
> +  meta = with lib; {
> +    description = "SNMPv3 user enumerator and attack tool";
> +    homepage = "https://github.com/hatlord/snmpwn";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bycEEE ];

You also need to add yourself to `maintainers/maintainer-list.nix` :)

From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpig: init at 1.6
Date: Sun, 31 Mar 2024 21:58:47 +0000
Message-ID: <300555.rc1545824528@nixpkgs.nixlore.dev>
In-Reply-To: <300555.patch.7583ec12b017@nixpkgs.nixlore.dev>
References: <300555@nixpkgs.nixlore.dev> <300555.patch.7583ec12b017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300555#discussion_r1545824528
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dh/dhcpig/package.nix b/pkgs/by-name/dh/dhcpig/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "DHCP exhaustion script written in python using scapy network library";
> +    homepage = "https://github.com/kamorin/DHCPig";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ tochiaha ];
> +    mainProgram = "dhc-pig";

```suggestion
    mainProgram = "dhcpig";
```

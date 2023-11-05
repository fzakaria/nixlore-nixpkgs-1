From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-firewall-tool: init at 0.0.1
Date: Sun, 05 Nov 2023 18:58:14 +0000
Message-ID: <265685.rc1382627978@nixpkgs.nixlore.dev>
In-Reply-To: <265685.patch.466e5b6f3069@nixpkgs.nixlore.dev>
References: <265685@nixpkgs.nixlore.dev> <265685.patch.466e5b6f3069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265685#discussion_r1382627978
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
> @@ -0,0 +1,17 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Temporarily manipulate the NixOS firewall";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ clerie ];
> +  };
> +

Nit:

```suggestion
```

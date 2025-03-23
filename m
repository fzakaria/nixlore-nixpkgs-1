From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdns: init at 1.4.0
Date: Sun, 23 Mar 2025 23:04:09 +0000
Message-ID: <392530.rc2009283804@nixpkgs.nixlore.dev>
In-Reply-To: <392530.patch.2e3da192f26d@nixpkgs.nixlore.dev>
References: <392530@nixpkgs.nixlore.dev> <392530.patch.2e3da192f26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392530#discussion_r2009283804
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdns/package.nix b/pkgs/by-name/sd/sdns/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "High-performance, recursive DNS resolver server with DNSSEC support, focused on preserving privacy.";
> +    mainProgram = "sdns";
> +    homepage = "https://sdns.dev";
> +    license = with licenses; [mit];
> +    maintainers = with maintainers; [abbe];
> +  };

```suggestion
  meta = {
    description = "High-performance, recursive DNS resolver server with DNSSEC support, focused on preserving privacy.";
    mainProgram = "sdns";
    homepage = "https://sdns.dev";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ abbe ];
  };
```
#371862

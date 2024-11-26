From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sublist3r: init at 1.1
Date: Tue, 26 Nov 2024 17:56:57 +0000
Message-ID: <357035.rc1859016012@nixpkgs.nixlore.dev>
In-Reply-To: <357035.patch.0ea44db4e82c@nixpkgs.nixlore.dev>
References: <357035@nixpkgs.nixlore.dev> <357035.patch.0ea44db4e82c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357035#discussion_r1859016012
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sublist3r/default.nix b/pkgs/tools/security/sublist3r/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Fast subdomains enumeration tool for penetration testers";
> +    homepage = "https://github.com/aboul3la/Sublist3r";
> +    license = lib.licenses.gpl2Oss;
> +    maintainers = with lib.maintainers [ kpanuragh ];

Syntax error
```suggestion
    maintainers = with lib.maintainers; [ kpanuragh ];
```

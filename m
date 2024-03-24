From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsocks: init at 1.0.4
Date: Sun, 24 Mar 2024 12:08:29 +0000
Message-ID: <296852.rc1536799821@nixpkgs.nixlore.dev>
In-Reply-To: <296852.patch.4d16584c4140@nixpkgs.nixlore.dev>
References: <296852@nixpkgs.nixlore.dev> <296852.patch.4d16584c4140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296852#discussion_r1536799821
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsocks/package.nix b/pkgs/by-name/mi/microsocks/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tiny, portable SOCKS5 server with very moderate resource usage";
> +    homepage = "https://github.com/rofl0r/microsocks";
> +    license = licenses.mit;
> +    mainProgram = "microsocks";
> +    maintainers = with maintainers; [ ramblurr ];

```suggestion
    maintainers = with lib.maintainers; [ ramblurr ];
```

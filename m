From: "Ligthiago" <Ligthiago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sesh: init at 0.12.0
Date: Sat, 10 Feb 2024 19:32:27 +0000
Message-ID: <287838.rc1485222969@nixpkgs.nixlore.dev>
In-Reply-To: <287838.patch.ba695f9ebfd5@nixpkgs.nixlore.dev>
References: <287838@nixpkgs.nixlore.dev> <287838.patch.ba695f9ebfd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287838#discussion_r1485222969
X-GitHub-Login: Ligthiago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sesh/package.nix b/pkgs/by-name/se/sesh/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  vendorHash = "sha256-zt1/gE4bVj+3yr9n0kT2FMYMEmiooy3k1lQ77rN6sTk=";
> +
> +  meta = with lib; {
> +    description = "Smart session manager for the terminal.";
> +    homepage = "https://github.com/joshmedeski/sesh";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Meliketoaste ];

Add mainProgram

```suggestion
    maintainers = with maintainers; [ Meliketoaste ];
    mainProgram = "sesh";
```

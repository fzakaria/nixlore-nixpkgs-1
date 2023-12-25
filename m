From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colstr: init at 1.0.0
Date: Mon, 25 Dec 2023 21:12:52 +0000
Message-ID: <276491.rc1436154125@nixpkgs.nixlore.dev>
In-Reply-To: <276491.patch.3522351939a8@nixpkgs.nixlore.dev>
References: <276491@nixpkgs.nixlore.dev> <276491.patch.3522351939a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276491#discussion_r1436154125
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colstr/package.nix b/pkgs/by-name/co/colstr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Deterministically output each input argument in a color assigned to it";
> +    homepage = "https://git.sleeping.town/wonder/colstr";
> +    license = with licenses; [ cc0 ];
> +    maintainers = with maintainers; [ annaaurora ];
> +  };

```suggestion
    mainProgram = "colstr";
  };
```

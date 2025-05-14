From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-mdb: init at 1.0.0
Date: Wed, 14 May 2025 07:47:26 +0000
Message-ID: <403322.rc2088295504@nixpkgs.nixlore.dev>
In-Reply-To: <403322.patch.30eebcb427ed@nixpkgs.nixlore.dev>
References: <403322@nixpkgs.nixlore.dev> <403322.patch.30eebcb427ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403322#discussion_r2088295504
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-mdb/package.nix b/pkgs/by-name/ta/taler-mdb/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://git.taler.net/taler-mdb.git";
> +    description = "Sales integration with the Multi-Drop-Bus of Snack machines, NFC readers and QR code display";
> +    license = lib.licenses.agpl3Plus;
> +    teams = with lib.teams; [ ngi ];
> +    maintainers = with lib.maintainers; [ ];
> +  };

```suggestion
    mainProgram = "taler-mdb";
  };
```

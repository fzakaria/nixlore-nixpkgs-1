From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inject: init at 5.2.1
Date: Sun, 17 Nov 2024 19:52:57 +0000
Message-ID: <356609.rc1845605299@nixpkgs.nixlore.dev>
In-Reply-To: <356609.patch.3b48d0996c2f@nixpkgs.nixlore.dev>
References: <356609@nixpkgs.nixlore.dev> <356609.patch.3b48d0996c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356609#discussion_r1845605299
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inject/default.nix b/pkgs/development/python-modules/inject/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Python dependency injection framework";
> +    homepage = "https://github.com/ivankorobkov/python-inject";
> +    changelog = "https://github.com/ivankorobkov/python-inject/blob/${version}/CHANGES.md";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ perchun ];

```suggestion
    maintainers = with lib.maintainers; [ perchun ];
```

From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Wed, 14 Aug 2024 14:00:02 +0000
Message-ID: <323927.rc1716988576@nixpkgs.nixlore.dev>
In-Reply-To: <323927.patch.122892a0488e@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev> <323927.patch.122892a0488e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#discussion_r1716988576
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypager/default.nix b/pkgs/development/python-modules/pypager/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [ "pypager" ];
> +
> +  meta = {
> +    description = "Pure Python pager (like \"more\" and \"less\")";
> +    homepage = "https://github.com/prompt-toolkit/pypager";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ taha-yassine ];

```suggestion
    maintainers = with lib.maintainers; [ taha-yassine ];
    mainProgram = "pypager";
```

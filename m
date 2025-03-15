From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-stakeholder: init at 0-unstable-2025-03-15
Date: Sat, 15 Mar 2025 23:51:54 +0000
Message-ID: <390236.rc1997419527@nixpkgs.nixlore.dev>
In-Reply-To: <390236.patch.8333a23b7d9f@nixpkgs.nixlore.dev>
References: <390236@nixpkgs.nixlore.dev> <390236.patch.8333a23b7d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390236#discussion_r1997419527
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-stakeholder/package.nix b/pkgs/by-name/ru/rust-stakeholder/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Generate impressive-looking terminal output to look busy when stakeholders walk by";
> +    homepage = "https://github.com/giacomo-b/rust-stakeholder";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.awwpotato ];

```suggestion
    maintainers = [ lib.maintainers.awwpotato ];
    mainProgram = "rust-stakeholder";
```

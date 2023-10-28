From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] daktilo: init at 0.5.0
Date: Sat, 28 Oct 2023 13:18:18 +0000
Message-ID: <263962.rc1375253643@nixpkgs.nixlore.dev>
In-Reply-To: <263962.patch.419c865d5b3a@nixpkgs.nixlore.dev>
References: <263962@nixpkgs.nixlore.dev> <263962.patch.419c865d5b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263962#discussion_r1375253643
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/daktilo/default.nix b/pkgs/tools/misc/daktilo/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Turn your keyboard into a typewriter";
> +    homepage = "https://github.com/orhun/daktilo";
> +    changelog = "https://github.com/orhun/daktilo/blob/${src.rev}/CHANGELOG.md";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ orhun ];

Let's set `mainProgram`

```suggestion
    maintainers = with maintainers; [ orhun ];
    mainProgram = "daktilo";
```

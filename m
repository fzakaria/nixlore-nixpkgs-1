From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] talecast: init at 0.1.39
Date: Tue, 02 Jul 2024 15:09:28 +0000
Message-ID: <321113.rc1662720596@nixpkgs.nixlore.dev>
In-Reply-To: <321113.patch.f16cfed8251c@nixpkgs.nixlore.dev>
References: <321113@nixpkgs.nixlore.dev> <321113.patch.f16cfed8251c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321113#discussion_r1662720596
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talecast/package.nix b/pkgs/by-name/ta/talecast/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  meta = {
> +    description = "Simple CLI podcatcher";
> +    homepage = "https://github.com/TBS1996/TaleCast";
> +    license = lib.licenses.mit;
> +    mainProgram = "talecast";
> +    maintainers = [ lib.maintainers.confusedalex ];

```suggestion
    maintainers = with lib.maintainers; [ confusedalex getchoo ];
```

this allows for cleaner diffs when new maintainers are added. feel free to add me btw :)

From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqruff: init at 0.11.0
Date: Wed, 07 Aug 2024 12:13:27 +0000
Message-ID: <332976.rc1706894201@nixpkgs.nixlore.dev>
In-Reply-To: <332976.patch.8c98ec9aab22@nixpkgs.nixlore.dev>
References: <332976@nixpkgs.nixlore.dev> <332976.patch.8c98ec9aab22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332976#discussion_r1706894201
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fast SQL formatter/linter";
> +    license = licenses.asl20;
> +    mainProgram = "sqruff";
> +    maintainers = with maintainers; [ cafkafk ];
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.linux;
    sourceProvenance = [ sourceTypes.binaryNativeCode ];
```

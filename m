From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Sun, 23 Feb 2025 17:43:16 +0000
Message-ID: <382594.rc1966843333@nixpkgs.nixlore.dev>
In-Reply-To: <382594.rc1966509346@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev> <382594.rc1966509346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#discussion_r1966843333
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
> @@ -144,17 +123,26 @@ buildGo122Module rec {
> [...]
> -    maintainers = with maintainers; [
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +    license = lib.licenses.asl20;
> +    mainProgram = "pulumi";
> +    maintainers = with lib.maintainers; [
>        trundle
>        veehaitch
> +      tie

Done.

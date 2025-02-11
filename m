From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] difftastic: 0.62.0 -> 0.63.0 and modernize
Date: Tue, 11 Feb 2025 20:40:08 +0000
Message-ID: <381237.rc1951570823@nixpkgs.nixlore.dev>
In-Reply-To: <381237.rc1951493949@nixpkgs.nixlore.dev>
References: <381237@nixpkgs.nixlore.dev> <381237.rc1951493949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381237#discussion_r1951570823
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
> @@ -5,50 +5,37 @@
> [...]
>      changelog = "https://github.com/Wilfred/difftastic/blob/${version}/CHANGELOG.md";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
>        ethancedwards8
>        figsoda
>        matthiasbeyer

Got it, thanks for your help

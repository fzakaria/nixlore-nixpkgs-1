From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireplace: init at 0-unstable-2020-02-02
Date: Tue, 10 Sep 2024 13:27:41 +0000
Message-ID: <340389.rc1751969598@nixpkgs.nixlore.dev>
In-Reply-To: <340389.patch.6bf23634b286@nixpkgs.nixlore.dev>
References: <340389@nixpkgs.nixlore.dev> <340389.patch.6bf23634b286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340389#discussion_r1751969598
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fireplace/package.nix b/pkgs/by-name/fi/fireplace/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    description = "Cozy fireplace in your terminal";
> +    homepage = "https://github.com/Wyatt915/fireplace";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      multivac61
> +      eclairevoyant

This is a low-priority leaf package written in C, so I'm fine to maintain this, but next time, if you're adding another person's name, please ask if they're willing to maintain first :slightly_smiling_face:

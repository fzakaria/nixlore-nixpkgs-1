From: "multivac61" <multivac61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireplace: init at 0-unstable-2020-02-02
Date: Tue, 10 Sep 2024 14:07:04 +0000
Message-ID: <340389.rc1752054606@nixpkgs.nixlore.dev>
In-Reply-To: <340389.rc1751969598@nixpkgs.nixlore.dev>
References: <340389@nixpkgs.nixlore.dev> <340389.rc1751969598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340389#discussion_r1752054606
X-GitHub-Login: multivac61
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

Sorry about that, [I misunderstood the above comment](https://github.com/NixOS/nixpkgs/pull/340389#discussion_r1749016514) and your 👍 emoji reaction.

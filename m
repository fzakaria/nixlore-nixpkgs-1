From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postprocessd: init at 0.3.0
Date: Sun, 08 Sep 2024 19:55:13 +0000
Message-ID: <338795.rc1749341610@nixpkgs.nixlore.dev>
In-Reply-To: <338795.patch.5d9936f63772@nixpkgs.nixlore.dev>
References: <338795@nixpkgs.nixlore.dev> <338795.patch.5d9936f63772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338795#discussion_r1749341610
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megapixels/package.nix b/pkgs/by-name/me/megapixels/package.nix
> @@ -54,6 +54,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      It would be nicer to develop some kind of plugin system that aligns more with the NixOS philosophy.
> +      This would allow:
> +      - Running Megapixels from a nix shell and have access to extra postprocessing scripts instead of having to install globally
> +      - Installing Megapixels for different users with different postprocessing scripts installed per user without requiring hacks like setting the `/org/postmarketos/megapixels/postprocessor` dconf setting manually
> +
> +      but I (@Luflosi) won't do that as:
> +      - I don't know how to do it
> +      - This is much simpler

```suggestion
```
I'm in favor of removing this since it's off-topic from the discussion of the patch

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Sat, 08 Mar 2025 12:51:54 +0000
Message-ID: <388091.rc1986072097@nixpkgs.nixlore.dev>
In-Reply-To: <388091.patch.abec506bd89b@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev> <388091.patch.abec506bd89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#discussion_r1986072097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308125154.lK6DzDzplhDzg18AVtl7evgvz4EbVuI2akg8cYFgd6o@z>

> diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://leancrypto.org/";
> +    description = "Lean cryptographic library usable for bare-metal environments";
> +    license =
> +      with lib.licenses;
> +      [
> +        gpl2Plus

What does that gpl2 here is it is supposedly not compatible?

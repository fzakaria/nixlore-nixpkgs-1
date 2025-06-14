From: "zacharyweiss" <zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deark: init at 1.7.0
Date: Sat, 14 Jun 2025 15:13:16 +0000
Message-ID: <412132.rc2146988666@nixpkgs.nixlore.dev>
In-Reply-To: <412132.rc2145364298@nixpkgs.nixlore.dev>
References: <412132@nixpkgs.nixlore.dev> <412132.rc2145364298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412132#discussion_r2146988666
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deark/package.nix b/pkgs/by-name/de/deark/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    longDescription = "Deark is a portable command-line utility that can decode certain types of files, and either convert them to a more-modern or more-readable format, or extract embedded files from them.";
> +    homepage = "https://entropymine.com/deark/";
> +    downloadPage = "https://github.com/jsummers/deark/";
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    license = with lib.licenses; [
> +      mit
> +      free
> +      unfreeRedistributable

@Aleksanaa pushed my best attempt at concisely listing / summarizing the foreign code licenses. Do my changes capture what you were looking for?

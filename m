From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inori: init at 0.2.1
Date: Mon, 06 Jan 2025 20:54:39 +0000
Message-ID: <371494.rc1904627928@nixpkgs.nixlore.dev>
In-Reply-To: <371494.rc1904544422@nixpkgs.nixlore.dev>
References: <371494@nixpkgs.nixlore.dev> <371494.rc1904544422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371494#discussion_r1904627928
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inori/package.nix b/pkgs/by-name/in/inori/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-37rqKr+KtSuTI7pyah3nDWYnuusDyBdXjBHSrficPcE=";
> +
> +  meta = {
> +    description = "Mpd client";
> +    homepage = "https://github.com/eshrh/inori";
> +    changelog = "https://github.com/eshrh/inori/releases/tag/${src.rev}";

Could also use `src.tag` here to avoid prefixing the `v` again

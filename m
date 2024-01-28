From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Sun, 28 Jan 2024 16:09:42 +0000
Message-ID: <283860.rc1468893960@nixpkgs.nixlore.dev>
In-Reply-To: <283860.rc1468864790@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.rc1468864790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1468893960
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  passthru = { inherit jdk; };
> +
> +  meta = {
> +    homepage = "https://infinitekind.com/moneydance";
> +    description =
> +      "Moneydance is an easy to use and full-featured personal finance app that doesn't compromise your privacy";

Very good; done. Thanks very much for the review.

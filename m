From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.kaleido: init at 0.2.1
Date: Wed, 04 Sep 2024 18:33:37 +0000
Message-ID: <339136.rc1744251736@nixpkgs.nixlore.dev>
In-Reply-To: <339136.rc1743790666@nixpkgs.nixlore.dev>
References: <339136@nixpkgs.nixlore.dev> <339136.rc1743790666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339136#discussion_r1744251736
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    description = "Fast static image export for web-based visualization libraries with zero dependencies";
> +    homepage = "https://github.com/plotly/Kaleido";
> +    changelog = "https://github.com/plotly/Kaleido/releases";
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +      "aarch64-linux"
> +      "aaarch64-darwin"

Oops!

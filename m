From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-pass: init at 1.17.5
Date: Fri, 07 Jun 2024 04:14:39 +0000
Message-ID: <317829.rc1630625314@nixpkgs.nixlore.dev>
In-Reply-To: <317829.rc1630249756@nixpkgs.nixlore.dev>
References: <317829@nixpkgs.nixlore.dev> <317829.rc1630249756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317829#discussion_r1630625314
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass/package.nix b/pkgs/by-name/pr/proton-pass/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --inherit-argv0
> +  '';
> +
> +  meta = {
> +    description = "Desktop application for Proton Pass";
> +    homepage = "https://proton.me/pass";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ ];

Hey, I am an avid user of ProtonPass myself, I can pick up the maintainance 🫡 `lib.maintainers.massimogengarelli`

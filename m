From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamrs-pro: init at 2.33.0
Date: Tue, 01 Apr 2025 22:47:29 +0000
Message-ID: <390482.rc2023772416@nixpkgs.nixlore.dev>
In-Reply-To: <390482.rc2023753316@nixpkgs.nixlore.dev>
References: <390482@nixpkgs.nixlore.dev> <390482.rc2023753316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390482#discussion_r2023772416
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamrs-pro/package.nix b/pkgs/by-name/ha/hamrs-pro/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  };
> +
> +  src = srcs.${stdenvNoCC.hostPlatform.system} or throwSystem;
> +
> +  meta = {
> +    homepage = "https://hamrs.app/";
> +    description = "Simple, portable logger tailored for activities like
> +Parks on the Air, Field Day, and more";

Oops. You're right. Nixfmt must have done that.

From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-grafana: init at 0.4.2
Date: Mon, 16 Jun 2025 10:55:22 +0000
Message-ID: <414556.rc2149661083@nixpkgs.nixlore.dev>
In-Reply-To: <414556.rc2149403708@nixpkgs.nixlore.dev>
References: <414556@nixpkgs.nixlore.dev> <414556.rc2149403708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414556#discussion_r2149661083
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-61nn/p6Un+uHuPK4hipJ3A2DhAEqpWTGefM8ENAOP1E=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"

the package doesnt have a version check, i can look into implementing one upstream. I will still look into implementing this on my other PRs :)

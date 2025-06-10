From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fosrl-gerbil: init at 1.0.0
Date: Tue, 10 Jun 2025 07:41:03 +0000
Message-ID: <414975.rc2137145483@nixpkgs.nixlore.dev>
In-Reply-To: <414975.patch.f605e57c4b21@nixpkgs.nixlore.dev>
References: <414975@nixpkgs.nixlore.dev> <414975.patch.f605e57c4b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414975#discussion_r2137145483
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-gerbil/package.nix b/pkgs/by-name/fo/fosrl-gerbil/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = {
> +    description = "Simple WireGuard interface management server";
> +    homepage = "https://github.com/fosrl/gerbil";
> +    changelog = "https://github.com/fosrl/gerbil/releases/tag/${version}";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ jackr ];
> +    platforms = lib.platforms.linux;

`mainProgram`?

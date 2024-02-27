From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycelium: init at 0.4.2
Date: Tue, 27 Feb 2024 18:04:36 +0000
Message-ID: <288956.rc1504719137@nixpkgs.nixlore.dev>
In-Reply-To: <288956.rc1504189244@nixpkgs.nixlore.dev>
References: <288956@nixpkgs.nixlore.dev> <288956.rc1504189244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288956#discussion_r1504719137
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mycelium/package.nix b/pkgs/by-name/my/mycelium/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "";
> +    homepage = "https://github.com/threefoldtech/mycelium";
> +    changelog = "https://github.com/threefoldtech/mycelium/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    mainProgram = "mycelium";

Will wait until 0.4.1

From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castero: init at 0.9.5
Date: Mon, 15 Apr 2024 05:59:26 +0000
Message-ID: <303771.rc1565215560@nixpkgs.nixlore.dev>
In-Reply-To: <303771.patch.87ef9f4b1598@nixpkgs.nixlore.dev>
References: <303771@nixpkgs.nixlore.dev> <303771.patch.87ef9f4b1598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303771#discussion_r1565215560
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/castero/package.nix b/pkgs/by-name/ca/castero/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    mainProgram = "castero";
> +    description = "TUI podcast client for the terminal";
> +    homepage = "https://github.com/xgi/castero";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ keto ];

maybe we should set platforms from vlc ? currently vlc doesnt support darwin, but this derivation uses platforms from python

logs
https://logs.ofborg.org/?key=nixos/nixpkgs.303771&attempt_id=4cc4b9b3-7f62-448b-8031-fe95cf101c1a

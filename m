From: "MichaelCDormann" <MichaelCDormann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-tui: init at 0.3.0
Date: Wed, 28 Feb 2024 23:05:19 +0000
Message-ID: <291476.rc1506780439@nixpkgs.nixlore.dev>
In-Reply-To: <291476.rc1506771836@nixpkgs.nixlore.dev>
References: <291476@nixpkgs.nixlore.dev> <291476.rc1506771836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291476#discussion_r1506780439
X-GitHub-Login: MichaelCDormann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roon-tui/package.nix b/pkgs/by-name/ro/roon-tui/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "A Roon Remote for the terminal";
> +    homepage = "https://github.com/TheAppgineer/roon-tui";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ MichaelCDormann ];
> +    platforms = [ "x86_64-linux" ];

From what I understand it probably could, but I can only test and verify on x86_64-linux. I figured if somebody wanted to verify that it works on other platforms and help maintain this derivation for those platforms they can. Is the best approach to go ahead and enable other platforms anyway?

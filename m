From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robrix: init at 0.1.0-pre-alpha
Date: Mon, 30 Dec 2024 11:59:44 +0000
Message-ID: <369367.rc1899496596@nixpkgs.nixlore.dev>
In-Reply-To: <369367.patch.8e975f307b6f@nixpkgs.nixlore.dev>
References: <369367@nixpkgs.nixlore.dev> <369367.patch.8e975f307b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369367#discussion_r1899496596
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/robrix/package.nix b/pkgs/by-name/ro/robrix/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  useFetchCargoVendor = true;
> +
> +  meta = {
> +    homepage = "https://github.com/project-robius/robrix";
> +    changelog = "https://github.com/project-robius/robrix/releases/tag/v${version}";
> +    description = "Robrix: a multi-platform Matrix chat client written in Rust using the Makepad UI toolkit and the Robius app dev framework";
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    mainProgram = "";

?

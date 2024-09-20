From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Fri, 20 Sep 2024 21:00:44 +0000
Message-ID: <343156.rc1769252800@nixpkgs.nixlore.dev>
In-Reply-To: <343156.patch.10597023a8a7@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev> <343156.patch.10597023a8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#discussion_r1769252800
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slackdump/package.nix b/pkgs/by-name/sl/slackdump/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  vendorHash = "sha256-6GVXzaJ5Lrt4fF0c9cbx6AqpgCwlYgKf6jUJkUyxc0s=";
> +
> +  meta = {
> +    homepage = "https://github.com/rusq/slackdump";
> +    changelog = "https://github.com/rusq/slackdump/releases/tag/v${version}";
> +    description = "Tools for saving Slack's data without admin privileges";
> +    platforms = lib.platforms.unix;

`lib.platforms.unix` is actually more than go supports, can be removed so it defaults to  `go.meta.platforms`

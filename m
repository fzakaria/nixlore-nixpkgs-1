From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Thu, 26 Sep 2024 08:30:00 +0000
Message-ID: <343156.rc1776621790@nixpkgs.nixlore.dev>
In-Reply-To: <343156.rc1776544450@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev> <343156.rc1776544450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#discussion_r1776621790
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slackdump/package.nix b/pkgs/by-name/sl/slackdump/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  vendorHash = "sha256-6GVXzaJ5Lrt4fF0c9cbx6AqpgCwlYgKf6jUJkUyxc0s=";
> +
> +  meta = {
> +    homepage = "https://github.com/rusq/slackdump";
> +    changelog = "https://github.com/rusq/slackdump/releases/tag/v${version}";
> +    description = "Tools for saving Slack's data without admin privileges";
> +    maintainers = with lib.maintainers; [ bot-wxt1221 ];
> +    license = lib.licenses.gpl3Plus;

@Aleksanaa @kirillrdy  I just read the instructions from homepage and find that slackdump will be used most widely. So `slackdump` will be `mainProgram` now.

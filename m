From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Fri, 20 Sep 2024 03:43:14 +0000
Message-ID: <343156.rc1767907543@nixpkgs.nixlore.dev>
In-Reply-To: <343156.rc1767864039@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev> <343156.rc1767864039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#discussion_r1767907543
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slackdump/package.nix b/pkgs/by-name/sl/slackdump/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-6GVXzaJ5Lrt4fF0c9cbx6AqpgCwlYgKf6jUJkUyxc0s=";
> +
> +  meta = {
> +    homepage = "https://github.com/rusq/slackdump";
> +    changelog = "https://github.com/rusq/slackdump/releases/tag/v${version}";
> +    description = "Save or export your private and public Slack messages, threads, files, and users locally without admin privileges.";

I don't think so. They provide diffrent functions.

Upd: A shorter description is now here.

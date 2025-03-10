From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix various blocking haskell packages
Date: Mon, 10 Mar 2025 17:41:43 +0000
Message-ID: <388510.rc1987752715@nixpkgs.nixlore.dev>
In-Reply-To: <388510.rc1987638774@nixpkgs.nixlore.dev>
References: <388510@nixpkgs.nixlore.dev> <388510.rc1987638774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388510#discussion_r1987752715
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2736,6 +2736,18 @@ self: super: {
> [...]
> +  # jailbreak to allow deepseq >= 1.5
> +  blucontrol = doJailbreak super.blucontrol;
> +
> +    # jailbreak to allow base >= 4.19
> +  taskwarrior = doJailbreak super.taskwarrior;
> +
> +  # jailbreak to allow network >= 3.2
> +  zre = doJailbreak super.zre;

thanks 👍 I'll drop the commit from this PR then

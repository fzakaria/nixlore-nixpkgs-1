From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix various blocking haskell packages
Date: Mon, 10 Mar 2025 16:27:18 +0000
Message-ID: <388510.rc1987638774@nixpkgs.nixlore.dev>
In-Reply-To: <388510.patch.84990cbb5011@nixpkgs.nixlore.dev>
References: <388510@nixpkgs.nixlore.dev> <388510.patch.84990cbb5011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388510#discussion_r1987638774
X-GitHub-Login: sorki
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

I've just uploaded a fix for this. I didn't notice it in the parent PR (sorry and thanks!). It should get fixed tomorrow so no need for jailbreak (but I don't mind reverting it myself later).

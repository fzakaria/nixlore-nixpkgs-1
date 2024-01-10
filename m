From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: drop
Date: Wed, 10 Jan 2024 15:40:07 +0000
Message-ID: <279997.rc1447562821@nixpkgs.nixlore.dev>
In-Reply-To: <279997.rc1447140055@nixpkgs.nixlore.dev>
References: <279997@nixpkgs.nixlore.dev> <279997.rc1447140055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279997#discussion_r1447562821
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -61,6 +61,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `mkosi` was updated to v19. Parts of the user interface have changed. Consult the
>    [release notes](https://github.com/systemd/mkosi/releases/tag/v19) for a list of changes.
>  
> +- The package `optparse-bash` is now dropped due to upstream inactivity. [Alternatives](https://github.com/shadawck/awesome-cli-frameworks#bashshell) available in Nixpkgs include [`argc`](https://github.com/sigoden/argc), [`argbash`](https://github.com/matejak/argbash), [`bashly`](https://github.com/DannyBen/bashly) and [`gum`](https://github.com/charmbracelet/gum), to name a few.

Not really, especially since all the options it provides are emumerated.
